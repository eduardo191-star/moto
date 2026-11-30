.class public abstract Lcom/android/server/pm/AppsFilterBase;
.super Ljava/lang/Object;
.source "AppsFilterBase.java"

# interfaces
.implements Lcom/android/server/pm/AppsFilterSnapshot;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/AppsFilterBase$ToString;
    }
.end annotation


# static fields
.field protected static final CACHE_INVALID:Z = false

.field protected static final CACHE_REBUILD_DELAY_MAX_MS:I = 0x2710

.field protected static final CACHE_REBUILD_DELAY_MIN_MS:I = 0x2710

.field protected static final CACHE_VALID:Z = true

.field protected static final DEBUG_ALLOW_ALL:Z = false

.field public static DEBUG_LOGGING:Z = false

.field public static DEBUG_TRACING:Z = false

.field protected static final TAG:Ljava/lang/String; = "AppsFilter"


# instance fields
.field protected volatile mCacheEnabled:Z

.field protected volatile mCacheReady:Z

.field protected final mCacheValid:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected mFeatureConfig:Lcom/android/server/pm/FeatureConfig;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected mForceQueryable:Lcom/android/server/utils/WatchedArraySet;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedArraySet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mForceQueryableByDevicePackageNames:[Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected mForceQueryableSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedArraySet<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field protected mHandler:Landroid/os/Handler;

.field protected mImplicitQueryableSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field protected mImplicitlyQueryable:Lcom/android/server/utils/WatchedSparseSetArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected volatile mNeedToUpdateCacheForImplicitAccess:Z

.field protected mOverlayReferenceMapper:Lcom/android/server/om/OverlayReferenceMapper;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected mProtectedBroadcasts:Lcom/android/server/utils/WatchedArraySet;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected mProtectedBroadcastsSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedArraySet<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field protected mQueriesViaComponent:Lcom/android/server/utils/WatchedSparseSetArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mQueriesViaComponentRequireRecompute:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected mQueriesViaComponentSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field protected mQueriesViaPackage:Lcom/android/server/utils/WatchedSparseSetArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mQueriesViaPackageSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field protected mQueryableViaUsesLibrary:Lcom/android/server/utils/WatchedSparseSetArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mQueryableViaUsesLibrarySnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field protected mQueryableViaUsesPermission:Lcom/android/server/utils/WatchedSparseSetArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mQueryableViaUsesPermissionSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field protected mRetainedImplicitlyQueryable:Lcom/android/server/utils/WatchedSparseSetArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mRetainedImplicitlyQueryableSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field protected mShouldFilterCache:Lcom/android/server/utils/WatchedSparseBooleanMatrix;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation runtime Lcom/android/server/utils/Watched;
    .end annotation
.end field

.field protected mShouldFilterCacheSnapshot:Lcom/android/server/utils/SnapshotCache;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/utils/SnapshotCache<",
            "Lcom/android/server/utils/WatchedSparseBooleanMatrix;",
            ">;"
        }
    .end annotation
.end field

.field protected mSystemAppsQueryable:Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected mSystemSigningDetails:Landroid/content/pm/SigningDetails;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$EzD-3Qgs3agQ0FfI--Dk-PGWLFc(Landroid/util/SparseArray;[ILcom/android/internal/util/function/QuadFunction;Ljava/lang/Integer;)Ljava/lang/String;
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/pm/AppsFilterBase;->lambda$dumpQueries$0(Landroid/util/SparseArray;[ILcom/android/internal/util/function/QuadFunction;Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 69
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    .line 70
    sput-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mQueriesViaComponentRequireRecompute:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 199
    iput-boolean v1, p0, Lcom/android/server/pm/AppsFilterBase;->mCacheReady:Z

    .line 200
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/pm/AppsFilterBase;->mCacheEnabled:Z

    .line 201
    iput-boolean v1, p0, Lcom/android/server/pm/AppsFilterBase;->mNeedToUpdateCacheForImplicitAccess:Z

    .line 205
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mCacheValid:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private static dumpPackageSet(Ljava/io/PrintWriter;Ljava/lang/Object;Landroid/util/ArraySet;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V
    .registers 10
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "subTitle"    # Ljava/lang/String;
    .param p4, "spacing"    # Ljava/lang/String;
    .param p5    # Lcom/android/server/pm/AppsFilterBase$ToString;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/PrintWriter;",
            "TT;",
            "Landroid/util/ArraySet<",
            "TT;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/AppsFilterBase$ToString<",
            "TT;>;)V"
        }
    .end annotation

    .line 833
    .local p1, "filteringId":Ljava/lang/Object;, "TT;"
    .local p2, "targetPkgSet":Landroid/util/ArraySet;, "Landroid/util/ArraySet<TT;>;"
    .local p5, "toString":Lcom/android/server/pm/AppsFilterBase$ToString;, "Lcom/android/server/pm/AppsFilterBase$ToString<TT;>;"
    if-eqz p2, :cond_4a

    invoke-virtual {p2}, Landroid/util/ArraySet;->size()I

    move-result v0

    if-lez v0, :cond_4a

    if-eqz p1, :cond_10

    .line 834
    invoke-virtual {p2, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 835
    :cond_10
    invoke-virtual {p0, p4}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 836
    invoke-virtual {p2}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    nop

    if-eqz v1, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 837
    .local v1, "item":Ljava/lang/Object;, "TT;"
    if-eqz p1, :cond_34

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 838
    :cond_34
    invoke-virtual {p0, p4}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v2

    const-string v3, "  "

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v2

    .line 839
    if-nez p5, :cond_42

    move-object v3, v1

    goto :goto_46

    :cond_42
    invoke-interface {p5, v1}, Lcom/android/server/pm/AppsFilterBase$ToString;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :goto_46
    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 841
    .end local v1    # "item":Ljava/lang/Object;, "TT;"
    :cond_49
    goto :goto_21

    .line 843
    :cond_4a
    return-void
.end method

.method private static dumpQueriesMap(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/utils/WatchedSparseSetArray;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V
    .registers 14
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1, "filteringId"    # Ljava/lang/Integer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "spacing"    # Ljava/lang/String;
    .param p4    # Lcom/android/server/pm/AppsFilterBase$ToString;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/lang/Integer;",
            "Lcom/android/server/utils/WatchedSparseSetArray<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/AppsFilterBase$ToString<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 805
    .local p2, "queriesMap":Lcom/android/server/utils/WatchedSparseSetArray;, "Lcom/android/server/utils/WatchedSparseSetArray<Ljava/lang/Integer;>;"
    .local p4, "toString":Lcom/android/server/pm/AppsFilterBase$ToString;, "Lcom/android/server/pm/AppsFilterBase$ToString<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p2}, Lcom/android/server/utils/WatchedSparseSetArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_53

    .line 806
    invoke-virtual {p2, v0}, Lcom/android/server/utils/WatchedSparseSetArray;->keyAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 807
    .local v1, "callingId":Ljava/lang/Integer;
    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 809
    nop

    .line 810
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p2, v2}, Lcom/android/server/utils/WatchedSparseSetArray;->get(I)Landroid/util/ArraySet;

    move-result-object v5

    .line 811
    if-nez p4, :cond_26

    .line 812
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v6, v2

    goto :goto_2b

    .line 813
    :cond_26
    invoke-interface {p4, v1}, Lcom/android/server/pm/AppsFilterBase$ToString;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object v6, v2

    .line 809
    :goto_2b
    const/4 v4, 0x0

    move-object v3, p0

    move-object v7, p3

    move-object v8, p4

    invoke-static/range {v3 .. v8}, Lcom/android/server/pm/AppsFilterBase;->dumpPackageSet(Ljava/io/PrintWriter;Ljava/lang/Object;Landroid/util/ArraySet;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    goto :goto_50

    .line 816
    :cond_33
    nop

    .line 817
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p2, v2}, Lcom/android/server/utils/WatchedSparseSetArray;->get(I)Landroid/util/ArraySet;

    move-result-object v5

    .line 818
    if-nez p4, :cond_44

    .line 819
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v6, v2

    goto :goto_49

    .line 820
    :cond_44
    invoke-interface {p4, v1}, Lcom/android/server/pm/AppsFilterBase$ToString;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object v6, v2

    .line 816
    :goto_49
    move-object v3, p0

    move-object v4, p1

    move-object v7, p3

    move-object v8, p4

    invoke-static/range {v3 .. v8}, Lcom/android/server/pm/AppsFilterBase;->dumpPackageSet(Ljava/io/PrintWriter;Ljava/lang/Object;Landroid/util/ArraySet;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 805
    .end local v1    # "callingId":Ljava/lang/Integer;
    :goto_50
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_53
    nop

    .line 824
    .end local v0    # "i":I
    return-void
.end method

.method private static isQueryableBySdkSandbox(II)Z
    .registers 3
    .param p0, "callingUid"    # I
    .param p1, "targetUid"    # I

    .line 323
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/content/pm/Flags;->allowSdkSandboxQueryIntentActivities()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 324
    invoke-static {p0}, Landroid/os/Process;->getAppUidForSdkSandboxUid(I)I

    move-result v0

    if-ne p1, v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 323
    :goto_f
    return v0
.end method

.method private static synthetic lambda$dumpQueries$0(Landroid/util/SparseArray;[ILcom/android/internal/util/function/QuadFunction;Ljava/lang/Integer;)Ljava/lang/String;
    .registers 14
    .param p0, "cache"    # Landroid/util/SparseArray;
    .param p1, "users"    # [I
    .param p2, "getPackagesForUid"    # Lcom/android/internal/util/function/QuadFunction;
    .param p3, "input"    # Ljava/lang/Integer;

    .line 719
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 720
    .local v0, "cachedValue":Ljava/lang/String;
    if-nez v0, :cond_80

    .line 721
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 722
    .local v1, "callingUid":I
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v2

    .line 723
    .local v2, "appId":I
    const/4 v3, 0x0

    .line 724
    .local v3, "packagesForUid":[Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "i":I
    array-length v5, p1

    .local v5, "size":I
    :goto_1b
    const/4 v6, 0x0

    if-nez v3, :cond_3c

    if-ge v4, v5, :cond_3c

    .line 725
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aget v8, p1, v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 726
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    .line 725
    invoke-interface {p2, v7, v8, v9, v6}, Lcom/android/internal/util/function/QuadFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v3, v6

    check-cast v3, [Ljava/lang/String;

    .line 724
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 728
    .end local v4    # "i":I
    .end local v5    # "size":I
    :cond_3c
    if-nez v3, :cond_55

    .line 729
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[app id "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " not installed]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_79

    .line 731
    :cond_55
    array-length v4, v3

    const/4 v5, 0x1

    if-ne v4, v5, :cond_5c

    aget-object v4, v3, v6

    goto :goto_78

    .line 732
    :cond_5c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-static {v5, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_78
    move-object v0, v4

    .line 734
    :goto_79
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {p0, v4, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 736
    .end local v1    # "callingUid":I
    .end local v2    # "appId":I
    .end local v3    # "packagesForUid":[Ljava/lang/String;
    :cond_80
    return-object v0
.end method

.method private static log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    .registers 5
    .param p0, "callingSetting"    # Ljava/lang/Object;
    .param p1, "targetPkgSetting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p2, "description"    # Ljava/lang/String;

    .line 704
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "interaction: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 705
    if-nez p0, :cond_11

    const-string/jumbo v1, "system"

    goto :goto_12

    :cond_11
    move-object v1, p0

    :goto_12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 704
    const-string v1, "AppsFilter"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 707
    return-void
.end method


# virtual methods
.method public canQueryPackage(Lcom/android/server/pm/pkg/AndroidPackage;Ljava/lang/String;)Z
    .registers 6
    .param p1, "querying"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "potentialTarget"    # Ljava/lang/String;

    .line 684
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    .line 685
    .local v0, "appId":I
    const/16 v1, 0x2710

    const/4 v2, 0x1

    if-ge v0, v1, :cond_e

    .line 686
    return v2

    .line 690
    :cond_e
    iget-object v1, p0, Lcom/android/server/pm/AppsFilterBase;->mFeatureConfig:Lcom/android/server/pm/FeatureConfig;

    invoke-interface {v1, p1}, Lcom/android/server/pm/FeatureConfig;->packageIsEnabled(Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v1

    if-nez v1, :cond_17

    .line 691
    return v2

    .line 694
    :cond_17
    invoke-static {p1}, Lcom/android/server/pm/AppsFilterUtils;->requestsQueryAllPackages(Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 695
    return v2

    .line 698
    :cond_1e
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getQueriesPackages()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_33

    .line 699
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getQueriesPackages()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    goto :goto_34

    :cond_33
    const/4 v2, 0x0

    .line 698
    :goto_34
    return v2
.end method

.method protected dumpForceQueryable(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/pm/AppsFilterBase$ToString;)V
    .registers 11
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "filteringAppId"    # Ljava/lang/Integer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/lang/Integer;",
            "Lcom/android/server/pm/AppsFilterBase$ToString<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 757
    .local p3, "expandPackages":Lcom/android/server/pm/AppsFilterBase$ToString;, "Lcom/android/server/pm/AppsFilterBase$ToString<Ljava/lang/Integer;>;"
    const-string v0, "  queries via forceQueryable:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 758
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mForceQueryable:Lcom/android/server/utils/WatchedArraySet;

    invoke-virtual {v0}, Lcom/android/server/utils/WatchedArraySet;->untrackedStorage()Landroid/util/ArraySet;

    move-result-object v3

    const-string v4, "forceQueryable"

    const-string v5, "  "

    move-object v1, p1

    move-object v2, p2

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Lcom/android/server/pm/AppsFilterBase;->dumpPackageSet(Ljava/io/PrintWriter;Ljava/lang/Object;Landroid/util/ArraySet;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 760
    return-void
.end method

.method public dumpQueries(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/pm/DumpState;[ILcom/android/internal/util/function/QuadFunction;)V
    .registers 10
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "filteringAppId"    # Ljava/lang/Integer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "dumpState"    # Lcom/android/server/pm/DumpState;
    .param p4, "users"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/lang/Integer;",
            "Lcom/android/server/pm/DumpState;",
            "[I",
            "Lcom/android/internal/util/function/QuadFunction<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 717
    .local p5, "getPackagesForUid":Lcom/android/internal/util/function/QuadFunction;, "Lcom/android/internal/util/function/QuadFunction<Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;[Ljava/lang/String;>;"
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 718
    .local v0, "cache":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    new-instance v1, Lcom/android/server/pm/AppsFilterBase$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p4, p5}, Lcom/android/server/pm/AppsFilterBase$$ExternalSyntheticLambda0;-><init>(Landroid/util/SparseArray;[ILcom/android/internal/util/function/QuadFunction;)V

    .line 738
    .local v1, "expandPackages":Lcom/android/server/pm/AppsFilterBase$ToString;, "Lcom/android/server/pm/AppsFilterBase$ToString<Ljava/lang/Integer;>;"
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 739
    const-string v2, "Queries:"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 740
    invoke-virtual {p3}, Lcom/android/server/pm/DumpState;->onTitlePrinted()Z

    .line 741
    iget-object v2, p0, Lcom/android/server/pm/AppsFilterBase;->mFeatureConfig:Lcom/android/server/pm/FeatureConfig;

    invoke-interface {v2}, Lcom/android/server/pm/FeatureConfig;->isGloballyEnabled()Z

    move-result v2

    if-nez v2, :cond_27

    .line 742
    const-string v2, "  DISABLED"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 743
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-nez v2, :cond_27

    .line 744
    return-void

    .line 747
    :cond_27
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  system apps queryable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/pm/AppsFilterBase;->mSystemAppsQueryable:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 748
    invoke-virtual {p0, p1, p2, v1}, Lcom/android/server/pm/AppsFilterBase;->dumpForceQueryable(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 749
    invoke-virtual {p0, p1, p2, v1}, Lcom/android/server/pm/AppsFilterBase;->dumpQueriesViaPackage(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 750
    invoke-virtual {p0, p1, p2, v1}, Lcom/android/server/pm/AppsFilterBase;->dumpQueriesViaComponent(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 751
    invoke-virtual {p0, p1, p2, p4, v1}, Lcom/android/server/pm/AppsFilterBase;->dumpQueriesViaImplicitlyQueryable(Ljava/io/PrintWriter;Ljava/lang/Integer;[ILcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 752
    invoke-virtual {p0, p1, p2, v1}, Lcom/android/server/pm/AppsFilterBase;->dumpQueriesViaUsesLibrary(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 753
    return-void
.end method

.method protected dumpQueriesViaComponent(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/pm/AppsFilterBase$ToString;)V
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "filteringAppId"    # Ljava/lang/Integer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/lang/Integer;",
            "Lcom/android/server/pm/AppsFilterBase$ToString<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 770
    .local p3, "expandPackages":Lcom/android/server/pm/AppsFilterBase$ToString;, "Lcom/android/server/pm/AppsFilterBase$ToString<Ljava/lang/Integer;>;"
    const-string v0, "  queries via component:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 771
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mQueriesViaComponent:Lcom/android/server/utils/WatchedSparseSetArray;

    const-string v1, "    "

    invoke-static {p1, p2, v0, v1, p3}, Lcom/android/server/pm/AppsFilterBase;->dumpQueriesMap(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/utils/WatchedSparseSetArray;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 772
    return-void
.end method

.method protected dumpQueriesViaImplicitlyQueryable(Ljava/io/PrintWriter;Ljava/lang/Integer;[ILcom/android/server/pm/AppsFilterBase$ToString;)V
    .registers 12
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "filteringAppId"    # Ljava/lang/Integer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "users"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/lang/Integer;",
            "[I",
            "Lcom/android/server/pm/AppsFilterBase$ToString<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 776
    .local p4, "expandPackages":Lcom/android/server/pm/AppsFilterBase$ToString;, "Lcom/android/server/pm/AppsFilterBase$ToString<Ljava/lang/Integer;>;"
    const-string v0, "  queryable via interaction:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 777
    array-length v0, p3

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_4f

    aget v2, p3, v1

    .line 778
    .local v2, "user":I
    const-string v3, "    User "

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->append(Ljava/lang/CharSequence;)Ljava/io/PrintWriter;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 779
    nop

    .line 780
    const/4 v3, 0x0

    if-nez p2, :cond_24

    move-object v4, v3

    goto :goto_30

    :cond_24
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v2, v4}, Landroid/os/UserHandle;->getUid(II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :goto_30
    iget-object v5, p0, Lcom/android/server/pm/AppsFilterBase;->mImplicitlyQueryable:Lcom/android/server/utils/WatchedSparseSetArray;

    .line 779
    const-string v6, "      "

    invoke-static {p1, v4, v5, v6, p4}, Lcom/android/server/pm/AppsFilterBase;->dumpQueriesMap(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/utils/WatchedSparseSetArray;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 782
    nop

    .line 783
    if-nez p2, :cond_3b

    goto :goto_47

    :cond_3b
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Landroid/os/UserHandle;->getUid(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :goto_47
    iget-object v4, p0, Lcom/android/server/pm/AppsFilterBase;->mRetainedImplicitlyQueryable:Lcom/android/server/utils/WatchedSparseSetArray;

    .line 782
    invoke-static {p1, v3, v4, v6, p4}, Lcom/android/server/pm/AppsFilterBase;->dumpQueriesMap(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/utils/WatchedSparseSetArray;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 777
    .end local v2    # "user":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 786
    :cond_4f
    return-void
.end method

.method protected dumpQueriesViaPackage(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/pm/AppsFilterBase$ToString;)V
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "filteringAppId"    # Ljava/lang/Integer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/lang/Integer;",
            "Lcom/android/server/pm/AppsFilterBase$ToString<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 764
    .local p3, "expandPackages":Lcom/android/server/pm/AppsFilterBase$ToString;, "Lcom/android/server/pm/AppsFilterBase$ToString<Ljava/lang/Integer;>;"
    const-string v0, "  queries via package name:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 765
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mQueriesViaPackage:Lcom/android/server/utils/WatchedSparseSetArray;

    const-string v1, "    "

    invoke-static {p1, p2, v0, v1, p3}, Lcom/android/server/pm/AppsFilterBase;->dumpQueriesMap(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/utils/WatchedSparseSetArray;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 766
    return-void
.end method

.method protected dumpQueriesViaUsesLibrary(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/pm/AppsFilterBase$ToString;)V
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "filteringAppId"    # Ljava/lang/Integer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/lang/Integer;",
            "Lcom/android/server/pm/AppsFilterBase$ToString<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 790
    .local p3, "expandPackages":Lcom/android/server/pm/AppsFilterBase$ToString;, "Lcom/android/server/pm/AppsFilterBase$ToString<Ljava/lang/Integer;>;"
    const-string v0, "  queryable via uses-library:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 791
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mQueryableViaUsesLibrary:Lcom/android/server/utils/WatchedSparseSetArray;

    const-string v1, "    "

    invoke-static {p1, p2, v0, v1, p3}, Lcom/android/server/pm/AppsFilterBase;->dumpQueriesMap(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/utils/WatchedSparseSetArray;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 793
    return-void
.end method

.method protected dumpQueriesViaUsesPermission(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/pm/AppsFilterBase$ToString;)V
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "filteringAppId"    # Ljava/lang/Integer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/lang/Integer;",
            "Lcom/android/server/pm/AppsFilterBase$ToString<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 797
    .local p3, "expandPackages":Lcom/android/server/pm/AppsFilterBase$ToString;, "Lcom/android/server/pm/AppsFilterBase$ToString<Ljava/lang/Integer;>;"
    const-string v0, "  queryable via uses-permission:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 798
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mQueryableViaUsesPermission:Lcom/android/server/utils/WatchedSparseSetArray;

    const-string v1, "    "

    invoke-static {p1, p2, v0, v1, p3}, Lcom/android/server/pm/AppsFilterBase;->dumpQueriesMap(Ljava/io/PrintWriter;Ljava/lang/Integer;Lcom/android/server/utils/WatchedSparseSetArray;Ljava/lang/String;Lcom/android/server/pm/AppsFilterBase$ToString;)V

    .line 800
    return-void
.end method

.method public getVisibilityAllowList(Lcom/android/server/pm/snapshot/PackageDataSnapshot;Lcom/android/server/pm/pkg/PackageStateInternal;[ILandroid/util/ArrayMap;)Landroid/util/SparseArray;
    .registers 24
    .param p1, "snapshot"    # Lcom/android/server/pm/snapshot/PackageDataSnapshot;
    .param p2, "setting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p3, "users"    # [I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/snapshot/PackageDataSnapshot;",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            "[I",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "+",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            ">;)",
            "Landroid/util/SparseArray<",
            "[I>;"
        }
    .end annotation

    .line 272
    .local p4, "existingSettings":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    move-object/from16 v0, p3

    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v1

    move-object/from16 v8, p0

    invoke-virtual {v8, v1}, Lcom/android/server/pm/AppsFilterBase;->isForceQueryable(I)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 273
    const/4 v1, 0x0

    return-object v1

    .line 276
    :cond_10
    new-instance v1, Landroid/util/SparseArray;

    array-length v2, v0

    invoke-direct {v1, v2}, Landroid/util/SparseArray;-><init>(I)V

    .line 277
    .local v1, "result":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    const/4 v2, 0x0

    move v9, v2

    .local v9, "u":I
    :goto_18
    array-length v2, v0

    if-ge v9, v2, :cond_91

    .line 278
    aget v10, v0, v9

    .line 279
    .local v10, "userId":I
    invoke-virtual/range {p4 .. p4}, Landroid/util/ArrayMap;->size()I

    move-result v2

    new-array v11, v2, [I

    .line 280
    .local v11, "appIds":[I
    const/4 v2, 0x0

    .line 281
    .local v2, "buffer":[I
    const/4 v3, 0x0

    .line 282
    .local v3, "allowListSize":I
    invoke-virtual/range {p4 .. p4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    move-object v12, v2

    move v13, v3

    move v14, v4

    .end local v2    # "buffer":[I
    .end local v3    # "allowListSize":I
    .local v12, "buffer":[I
    .local v13, "allowListSize":I
    .local v14, "i":I
    :goto_2e
    if-ltz v14, :cond_81

    .line 283
    move-object/from16 v15, p4

    invoke-virtual {v15, v14}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 284
    .local v16, "existingSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-interface/range {v16 .. v16}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v7

    .line 285
    .local v7, "existingAppId":I
    const/16 v2, 0x2710

    if-ge v7, v2, :cond_43

    .line 286
    goto :goto_7a

    .line 288
    :cond_43
    const/4 v6, 0x0

    invoke-static {v11, v6, v13, v7}, Ljava/util/Arrays;->binarySearch([IIII)I

    move-result v5

    .line 289
    .local v5, "loc":I
    if-ltz v5, :cond_4b

    .line 290
    goto :goto_7a

    .line 292
    :cond_4b
    invoke-static {v10, v7}, Landroid/os/UserHandle;->getUid(II)I

    move-result v17

    .line 293
    .local v17, "existingUid":I
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, v17

    move v0, v5

    .end local v5    # "loc":I
    .local v0, "loc":I
    move-object/from16 v5, v16

    move v8, v6

    move-object/from16 v6, p2

    move/from16 v18, v7

    .end local v7    # "existingAppId":I
    .local v18, "existingAppId":I
    move v7, v10

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/pm/AppsFilterBase;->shouldFilterApplication(Lcom/android/server/pm/snapshot/PackageDataSnapshot;ILjava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;I)Z

    move-result v2

    if-nez v2, :cond_7a

    .line 295
    if-nez v12, :cond_69

    .line 296
    array-length v2, v11

    new-array v12, v2, [I

    .line 298
    :cond_69
    not-int v2, v0

    .line 299
    .local v2, "insert":I
    sub-int v3, v13, v2

    invoke-static {v11, v2, v12, v8, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 300
    aput v18, v11, v2

    .line 301
    add-int/lit8 v3, v2, 0x1

    sub-int v4, v13, v2

    invoke-static {v12, v8, v11, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 302
    add-int/lit8 v13, v13, 0x1

    .line 282
    .end local v0    # "loc":I
    .end local v2    # "insert":I
    .end local v16    # "existingSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v17    # "existingUid":I
    .end local v18    # "existingAppId":I
    :cond_7a
    :goto_7a
    add-int/lit8 v14, v14, -0x1

    move-object/from16 v8, p0

    move-object/from16 v0, p3

    goto :goto_2e

    :cond_81
    move-object/from16 v15, p4

    .line 305
    .end local v14    # "i":I
    invoke-static {v11, v13}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    invoke-virtual {v1, v10, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 277
    .end local v10    # "userId":I
    .end local v11    # "appIds":[I
    .end local v12    # "buffer":[I
    .end local v13    # "allowListSize":I
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v8, p0

    move-object/from16 v0, p3

    goto :goto_18

    :cond_91
    move-object/from16 v15, p4

    .line 307
    .end local v9    # "u":I
    return-object v1
.end method

.method getVisibilityAllowList(Lcom/android/server/pm/snapshot/PackageDataSnapshot;Lcom/android/server/pm/pkg/PackageStateInternal;[ILcom/android/server/utils/WatchedArrayMap;)Landroid/util/SparseArray;
    .registers 6
    .param p1, "snapshot"    # Lcom/android/server/pm/snapshot/PackageDataSnapshot;
    .param p2, "setting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p3, "users"    # [I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/snapshot/PackageDataSnapshot;",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            "[I",
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Ljava/lang/String;",
            "+",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            ">;)",
            "Landroid/util/SparseArray<",
            "[I>;"
        }
    .end annotation

    .line 318
    .local p4, "existingSettings":Lcom/android/server/utils/WatchedArrayMap;, "Lcom/android/server/utils/WatchedArrayMap<Ljava/lang/String;+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    nop

    .line 319
    invoke-virtual {p4}, Lcom/android/server/utils/WatchedArrayMap;->untrackedStorage()Landroid/util/ArrayMap;

    move-result-object v0

    .line 318
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/server/pm/AppsFilterBase;->getVisibilityAllowList(Lcom/android/server/pm/snapshot/PackageDataSnapshot;Lcom/android/server/pm/pkg/PackageStateInternal;[ILandroid/util/ArrayMap;)Landroid/util/SparseArray;

    move-result-object v0

    return-object v0
.end method

.method protected isForceQueryable(I)Z
    .registers 4
    .param p1, "callingAppId"    # I

    .line 208
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mForceQueryable:Lcom/android/server/utils/WatchedArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/utils/WatchedArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected isImplicitlyQueryable(II)Z
    .registers 5
    .param p1, "callingUid"    # I
    .param p2, "targetUid"    # I

    .line 220
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mImplicitlyQueryable:Lcom/android/server/utils/WatchedSparseSetArray;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/utils/WatchedSparseSetArray;->contains(ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected isQueryableViaComponent(II)Z
    .registers 5
    .param p1, "callingAppId"    # I
    .param p2, "targetAppId"    # I

    .line 216
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mQueriesViaComponent:Lcom/android/server/utils/WatchedSparseSetArray;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/utils/WatchedSparseSetArray;->contains(ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected isQueryableViaComponentWhenRequireRecompute(Landroid/util/ArrayMap;Lcom/android/server/pm/pkg/PackageStateInternal;Landroid/util/ArraySet;Lcom/android/server/pm/pkg/AndroidPackage;II)Z
    .registers 11
    .param p2, "callingPkgSetting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p4, "targetPkg"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p5, "callingAppId"    # I
    .param p6, "targetAppId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "+",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            ">;",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            "Landroid/util/ArraySet<",
            "Lcom/android/server/pm/pkg/PackageStateInternal;",
            ">;",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "II)Z"
        }
    .end annotation

    .line 244
    .local p1, "existingSettings":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;+Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .local p3, "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    const/4 v0, 0x1

    if-eqz p2, :cond_16

    .line 245
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v1

    if-eqz v1, :cond_36

    .line 246
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/pm/AppsFilterBase;->mProtectedBroadcasts:Lcom/android/server/utils/WatchedArraySet;

    invoke-static {v1, p4, v2}, Lcom/android/server/pm/AppsFilterUtils;->canQueryViaComponents(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/utils/WatchedArraySet;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 248
    return v0

    .line 251
    :cond_16
    invoke-virtual {p3}, Landroid/util/ArraySet;->size()I

    move-result v1

    sub-int/2addr v1, v0

    .local v1, "i":I
    :goto_1b
    if-ltz v1, :cond_36

    .line 252
    nop

    .line 253
    invoke-virtual {p3, v1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/pkg/PackageStateInternal;

    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v2

    .line 254
    .local v2, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v2, :cond_33

    iget-object v3, p0, Lcom/android/server/pm/AppsFilterBase;->mProtectedBroadcasts:Lcom/android/server/utils/WatchedArraySet;

    invoke-static {v2, p4, v3}, Lcom/android/server/pm/AppsFilterUtils;->canQueryViaComponents(Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/pm/pkg/AndroidPackage;Lcom/android/server/utils/WatchedArraySet;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 256
    return v0

    .line 251
    .end local v2    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_33
    add-int/lit8 v1, v1, -0x1

    goto :goto_1b

    .line 260
    .end local v1    # "i":I
    :cond_36
    const/4 v0, 0x0

    return v0
.end method

.method protected isQueryableViaPackage(II)Z
    .registers 5
    .param p1, "callingAppId"    # I
    .param p2, "targetAppId"    # I

    .line 212
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mQueriesViaPackage:Lcom/android/server/utils/WatchedSparseSetArray;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/utils/WatchedSparseSetArray;->contains(ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected isQueryableViaUsesLibrary(II)Z
    .registers 5
    .param p1, "callingAppId"    # I
    .param p2, "targetAppId"    # I

    .line 228
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mQueryableViaUsesLibrary:Lcom/android/server/utils/WatchedSparseSetArray;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/utils/WatchedSparseSetArray;->contains(ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected isQueryableViaUsesPermission(II)Z
    .registers 5
    .param p1, "callingAppId"    # I
    .param p2, "targetAppId"    # I

    .line 232
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mQueryableViaUsesPermission:Lcom/android/server/utils/WatchedSparseSetArray;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/utils/WatchedSparseSetArray;->contains(ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected isRetainedImplicitlyQueryable(II)Z
    .registers 5
    .param p1, "callingUid"    # I
    .param p2, "targetUid"    # I

    .line 224
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mRetainedImplicitlyQueryable:Lcom/android/server/utils/WatchedSparseSetArray;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/utils/WatchedSparseSetArray;->contains(ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public shouldFilterApplication(Lcom/android/server/pm/snapshot/PackageDataSnapshot;ILjava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;I)Z
    .registers 20
    .param p1, "snapshot"    # Lcom/android/server/pm/snapshot/PackageDataSnapshot;
    .param p2, "callingUid"    # I
    .param p3, "callingSetting"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "targetPkgSetting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p5, "userId"    # I

    .line 335
    move-object v7, p0

    move/from16 v8, p2

    move/from16 v9, p5

    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    const-wide/32 v10, 0x40000

    if-eqz v0, :cond_12

    .line 336
    const-string/jumbo v0, "shouldFilterApplication"

    invoke-static {v10, v11, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 339
    :cond_12
    :try_start_12
    invoke-static/range {p2 .. p2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    .line 340
    .local v0, "callingAppId":I
    const/16 v1, 0x2710

    const/4 v12, 0x0

    if-lt v0, v1, :cond_c6

    .line 341
    invoke-interface/range {p4 .. p4}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v2

    if-lt v2, v1, :cond_c1

    .line 342
    invoke-interface/range {p4 .. p4}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v1

    if-ne v0, v1, :cond_2d

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    goto/16 :goto_ca

    .line 344
    :cond_2d
    invoke-static {v0}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v1

    const/4 v13, 0x1

    if-eqz v1, :cond_64

    .line 345
    invoke-interface/range {p4 .. p4}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v1

    .line 346
    .local v1, "targetAppId":I
    invoke-static {v9, v1}, Landroid/os/UserHandle;->getUid(II)I

    move-result v2

    .line 349
    .local v2, "targetUid":I
    invoke-interface/range {p4 .. p4}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/android/server/pm/AppsFilterBase;->isForceQueryable(I)Z

    move-result v3

    if-nez v3, :cond_5b

    .line 350
    invoke-virtual {p0, v8, v2}, Lcom/android/server/pm/AppsFilterBase;->isImplicitlyQueryable(II)Z

    move-result v3

    if-nez v3, :cond_5b

    .line 351
    invoke-static {v8, v2}, Lcom/android/server/pm/AppsFilterBase;->isQueryableBySdkSandbox(II)Z

    move-result v3
    :try_end_50
    .catchall {:try_start_12 .. :try_end_50} :catchall_54

    if-nez v3, :cond_5b

    move v12, v13

    goto :goto_5c

    .line 371
    .end local v0    # "callingAppId":I
    .end local v1    # "targetAppId":I
    .end local v2    # "targetUid":I
    :catchall_54
    move-exception v0

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    goto/16 :goto_d3

    .line 351
    .restart local v0    # "callingAppId":I
    .restart local v1    # "targetAppId":I
    .restart local v2    # "targetUid":I
    :cond_5b
    nop

    .line 371
    :goto_5c
    sget-boolean v3, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v3, :cond_63

    .line 372
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 349
    :cond_63
    return v12

    .line 354
    .end local v1    # "targetAppId":I
    .end local v2    # "targetUid":I
    :cond_64
    :try_start_64
    iget-boolean v1, v7, Lcom/android/server/pm/AppsFilterBase;->mCacheReady:Z

    if-eqz v1, :cond_80

    iget-boolean v1, v7, Lcom/android/server/pm/AppsFilterBase;->mCacheEnabled:Z

    if-eqz v1, :cond_80

    .line 355
    nop

    .line 356
    invoke-interface/range {p4 .. p4}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v1

    .line 355
    invoke-virtual {p0, v8, v1, v9}, Lcom/android/server/pm/AppsFilterBase;->shouldFilterApplicationUsingCache(III)Z

    move-result v1
    :try_end_75
    .catchall {:try_start_64 .. :try_end_75} :catchall_54

    if-nez v1, :cond_9b

    .line 358
    nop

    .line 371
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_7f

    .line 372
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 358
    :cond_7f
    return v12

    .line 361
    :cond_80
    :try_start_80
    move-object v2, p1

    check-cast v2, Lcom/android/server/pm/Computer;

    move-object v1, p0

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/AppsFilterBase;->shouldFilterApplicationInternal(Lcom/android/server/pm/Computer;ILjava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;I)Z

    move-result v1
    :try_end_90
    .catchall {:try_start_80 .. :try_end_90} :catchall_54

    if-nez v1, :cond_9b

    .line 363
    nop

    .line 371
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_9a

    .line 372
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 363
    :cond_9a
    return v12

    .line 366
    :cond_9b
    :try_start_9b
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-nez v1, :cond_a7

    iget-object v1, v7, Lcom/android/server/pm/AppsFilterBase;->mFeatureConfig:Lcom/android/server/pm/FeatureConfig;

    invoke-interface {v1, v0}, Lcom/android/server/pm/FeatureConfig;->isLoggingEnabled(I)Z

    move-result v1

    if-eqz v1, :cond_a8

    :cond_a7
    goto :goto_ad

    :cond_a8
    move-object/from16 v2, p3

    move-object/from16 v3, p4

    goto :goto_b6

    .line 367
    :goto_ad
    const-string v1, "BLOCKED"
    :try_end_af
    .catchall {:try_start_9b .. :try_end_af} :catchall_54

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    :try_start_b3
    invoke-static {v2, v3, v1}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_b6
    .catchall {:try_start_b3 .. :try_end_b6} :catchall_bf

    .line 369
    :goto_b6
    nop

    .line 371
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_be

    .line 372
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 369
    :cond_be
    return v13

    .line 371
    .end local v0    # "callingAppId":I
    :catchall_bf
    move-exception v0

    goto :goto_d3

    .line 341
    .restart local v0    # "callingAppId":I
    :cond_c1
    move-object/from16 v2, p3

    move-object/from16 v3, p4

    goto :goto_ca

    .line 340
    :cond_c6
    move-object/from16 v2, p3

    move-object/from16 v3, p4

    .line 343
    :goto_ca
    nop

    .line 371
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_d2

    .line 372
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 343
    :cond_d2
    return v12

    .line 371
    .end local v0    # "callingAppId":I
    :goto_d3
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_da

    .line 372
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 374
    :cond_da
    throw v0
.end method

.method protected shouldFilterApplicationInternal(Lcom/android/server/pm/Computer;ILjava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;I)Z
    .registers 28
    .param p1, "snapshot"    # Lcom/android/server/pm/Computer;
    .param p2, "callingUid"    # I
    .param p3, "callingSetting"    # Ljava/lang/Object;
    .param p4, "targetPkgSetting"    # Lcom/android/server/pm/pkg/PackageStateInternal;
    .param p5, "targetUserId"    # I

    .line 396
    move-object/from16 v8, p0

    move/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move/from16 v12, p5

    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    const-wide/32 v13, 0x40000

    if-eqz v0, :cond_17

    .line 397
    const-string/jumbo v0, "shouldFilterApplicationInternal"

    invoke-static {v13, v14, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 400
    :cond_17
    :try_start_17
    iget-object v0, v8, Lcom/android/server/pm/AppsFilterBase;->mFeatureConfig:Lcom/android/server/pm/FeatureConfig;

    invoke-interface {v0}, Lcom/android/server/pm/FeatureConfig;->isGloballyEnabled()Z

    move-result v0
    :try_end_1d
    .catchall {:try_start_17 .. :try_end_1d} :catchall_2e

    move v15, v0

    .line 401
    .local v15, "featureEnabled":Z
    const-string v0, "AppsFilter"

    const/16 v16, 0x0

    if-nez v15, :cond_3a

    .line 402
    :try_start_24
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v1, :cond_31

    .line 403
    const-string v1, "filtering disabled; skipped"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2d
    .catchall {:try_start_24 .. :try_end_2d} :catchall_2e

    goto :goto_31

    .line 673
    .end local v15    # "featureEnabled":Z
    :catchall_2e
    move-exception v0

    goto/16 :goto_574

    .line 405
    .restart local v15    # "featureEnabled":Z
    :cond_31
    :goto_31
    nop

    .line 673
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_39

    .line 674
    invoke-static {v13, v14}, Landroid/os/Trace;->traceEnd(J)V

    .line 405
    :cond_39
    return v16

    .line 407
    :cond_3a
    const/16 v17, 0x1

    if-nez v10, :cond_5b

    .line 408
    :try_start_3e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No setting found for non system uid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_52
    .catchall {:try_start_3e .. :try_end_52} :catchall_2e

    .line 409
    nop

    .line 673
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_5a

    .line 674
    invoke-static {v13, v14}, Landroid/os/Trace;->traceEnd(J)V

    .line 409
    :cond_5a
    return v17

    .line 412
    :cond_5b
    :try_start_5b
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_64

    .line 413
    const-string v1, "getAppId"

    invoke-static {v13, v14, v1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 415
    :cond_64
    invoke-static/range {p2 .. p2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v1

    move v7, v1

    .line 416
    .local v7, "callingAppId":I
    invoke-interface/range {p4 .. p4}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v1

    move v6, v1

    .line 417
    .local v6, "targetAppId":I
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_75

    .line 418
    invoke-static {v13, v14}, Landroid/os/Trace;->traceEnd(J)V

    .line 420
    :cond_75
    if-eq v7, v6, :cond_55a

    const/16 v1, 0x2710

    if-lt v7, v1, :cond_55a

    if-ge v6, v1, :cond_83

    move v1, v6

    move/from16 v21, v15

    move v15, v7

    goto/16 :goto_55e

    .line 430
    :cond_83
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_8c

    .line 431
    const-string v1, "callingSetting instanceof"

    invoke-static {v13, v14, v1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 433
    :cond_8c
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    move-object v5, v1

    .line 435
    .local v5, "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    instance-of v1, v10, Lcom/android/server/pm/pkg/PackageStateInternal;
    :try_end_94
    .catchall {:try_start_5b .. :try_end_94} :catchall_2e

    if-eqz v1, :cond_bf

    .line 436
    :try_start_96
    move-object v1, v10

    check-cast v1, Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 437
    .local v1, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageState;->hasSharedUser()Z

    move-result v2

    if-eqz v2, :cond_ba

    .line 438
    const/4 v2, 0x0

    .line 439
    .local v2, "callingPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    nop

    .line 440
    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageState;->getSharedUserAppId()I

    move-result v3
    :try_end_a5
    .catchall {:try_start_96 .. :try_end_a5} :catchall_b5

    move-object/from16 v4, p1

    :try_start_a7
    invoke-interface {v4, v3}, Lcom/android/server/pm/Computer;->getSharedUser(I)Lcom/android/server/pm/pkg/SharedUserApi;

    move-result-object v3

    .line 441
    .local v3, "sharedUserApi":Lcom/android/server/pm/pkg/SharedUserApi;
    if-eqz v3, :cond_b4

    .line 442
    invoke-interface {v3}, Lcom/android/server/pm/pkg/SharedUserApi;->getPackageStates()Landroid/util/ArraySet;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/util/ArraySet;->addAll(Landroid/util/ArraySet;)V

    .line 444
    .end local v3    # "sharedUserApi":Lcom/android/server/pm/pkg/SharedUserApi;
    :cond_b4
    goto :goto_bd

    .line 673
    .end local v1    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v2    # "callingPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v5    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v6    # "targetAppId":I
    .end local v7    # "callingAppId":I
    .end local v15    # "featureEnabled":Z
    :catchall_b5
    move-exception v0

    move-object/from16 v4, p1

    goto/16 :goto_574

    .line 445
    .restart local v1    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v5    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v6    # "targetAppId":I
    .restart local v7    # "callingAppId":I
    .restart local v15    # "featureEnabled":Z
    :cond_ba
    move-object/from16 v4, p1

    move-object v2, v1

    .line 447
    .end local v1    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local v2    # "callingPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    :goto_bd
    move-object v13, v2

    goto :goto_cd

    .line 448
    .end local v2    # "callingPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    :cond_bf
    move-object/from16 v4, p1

    const/4 v2, 0x0

    .line 449
    .restart local v2    # "callingPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    move-object v1, v10

    check-cast v1, Lcom/android/server/pm/SharedUserSetting;

    .line 450
    invoke-virtual {v1}, Lcom/android/server/pm/SharedUserSetting;->getPackageStates()Landroid/util/ArraySet;

    move-result-object v1

    .line 449
    invoke-virtual {v5, v1}, Landroid/util/ArraySet;->addAll(Landroid/util/ArraySet;)V

    move-object v13, v2

    .line 452
    .end local v2    # "callingPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .local v13, "callingPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    :goto_cd
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_d7

    .line 453
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_d7
    .catchall {:try_start_a7 .. :try_end_d7} :catchall_2e

    .line 456
    :cond_d7
    const-string v1, "DISABLED"

    if-eqz v13, :cond_100

    .line 457
    :try_start_db
    invoke-interface {v13}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v2

    if-eqz v2, :cond_132

    iget-object v2, v8, Lcom/android/server/pm/AppsFilterBase;->mFeatureConfig:Lcom/android/server/pm/FeatureConfig;

    .line 458
    invoke-interface {v13}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/server/pm/FeatureConfig;->packageIsEnabled(Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v2

    if-nez v2, :cond_132

    .line 459
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v0, :cond_f4

    .line 460
    invoke-static {v10, v11, v1}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_f4
    .catchall {:try_start_db .. :try_end_f4} :catchall_2e

    .line 462
    :cond_f4
    nop

    .line 673
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_ff

    .line 674
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 462
    :cond_ff
    return v16

    .line 465
    :cond_100
    :try_start_100
    invoke-virtual {v5}, Landroid/util/ArraySet;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_106
    if-ltz v2, :cond_132

    .line 466
    invoke-virtual {v5, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/pkg/PackageStateInternal;

    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v3

    .line 467
    .local v3, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v3, :cond_12f

    iget-object v14, v8, Lcom/android/server/pm/AppsFilterBase;->mFeatureConfig:Lcom/android/server/pm/FeatureConfig;

    invoke-interface {v14, v3}, Lcom/android/server/pm/FeatureConfig;->packageIsEnabled(Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v14

    if-nez v14, :cond_12f

    .line 468
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v0, :cond_123

    .line 469
    invoke-static {v10, v11, v1}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_123
    .catchall {:try_start_100 .. :try_end_123} :catchall_2e

    .line 471
    :cond_123
    nop

    .line 673
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_12e

    .line 674
    const-wide/32 v17, 0x40000

    invoke-static/range {v17 .. v18}, Landroid/os/Trace;->traceEnd(J)V

    .line 471
    :cond_12e
    return v16

    .line 465
    .end local v3    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_12f
    add-int/lit8 v2, v2, -0x1

    goto :goto_106

    .line 477
    .end local v2    # "i":I
    :cond_132
    :try_start_132
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z
    :try_end_134
    .catchall {:try_start_132 .. :try_end_134} :catchall_548

    if-eqz v1, :cond_148

    .line 478
    :try_start_136
    const-string/jumbo v1, "requestsQueryAllPackages"

    const-wide/32 v2, 0x40000

    invoke-static {v2, v3, v1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    goto :goto_148

    .line 494
    :catchall_140
    move-exception v0

    move-object v4, v5

    move v1, v6

    move/from16 v21, v15

    move v15, v7

    goto/16 :goto_54e

    .line 480
    :cond_148
    :goto_148
    if-eqz v13, :cond_170

    .line 481
    invoke-interface {v13}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v1

    if-eqz v1, :cond_1a3

    .line 482
    invoke-interface {v13}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/pm/AppsFilterUtils;->requestsQueryAllPackages(Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v1
    :try_end_158
    .catchall {:try_start_136 .. :try_end_158} :catchall_140

    if-eqz v1, :cond_1a3

    .line 483
    nop

    .line 494
    :try_start_15b
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_165

    .line 495
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_165
    .catchall {:try_start_15b .. :try_end_165} :catchall_2e

    .line 673
    :cond_165
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_16f

    .line 674
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 483
    :cond_16f
    return v16

    .line 486
    :cond_170
    :try_start_170
    invoke-virtual {v5}, Landroid/util/ArraySet;->size()I

    move-result v1
    :try_end_174
    .catchall {:try_start_170 .. :try_end_174} :catchall_548

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_176
    if-ltz v1, :cond_1a3

    .line 487
    :try_start_178
    invoke-virtual {v5, v1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/pkg/PackageStateInternal;

    invoke-interface {v2}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v2

    .line 488
    .local v2, "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v2, :cond_1a0

    invoke-static {v2}, Lcom/android/server/pm/AppsFilterUtils;->requestsQueryAllPackages(Lcom/android/server/pm/pkg/AndroidPackage;)Z

    move-result v3
    :try_end_188
    .catchall {:try_start_178 .. :try_end_188} :catchall_140

    if-eqz v3, :cond_1a0

    .line 489
    nop

    .line 494
    :try_start_18b
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_195

    .line 495
    const-wide/32 v17, 0x40000

    invoke-static/range {v17 .. v18}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_195
    .catchall {:try_start_18b .. :try_end_195} :catchall_2e

    .line 673
    :cond_195
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_19f

    .line 674
    const-wide/32 v17, 0x40000

    invoke-static/range {v17 .. v18}, Landroid/os/Trace;->traceEnd(J)V

    .line 489
    :cond_19f
    return v16

    .line 486
    .end local v2    # "pkg":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_1a0
    add-int/lit8 v1, v1, -0x1

    goto :goto_176

    .line 494
    .end local v1    # "i":I
    :cond_1a3
    :try_start_1a3
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_1ad

    .line 495
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 501
    :cond_1ad
    invoke-interface/range {p4 .. p4}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPkg()Lcom/android/internal/pm/parsing/pkg/AndroidPackageInternal;

    move-result-object v1

    move-object v14, v1

    .line 502
    .local v14, "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v14, :cond_1ca

    .line 503
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v1, :cond_1be

    .line 504
    const-string/jumbo v1, "shouldFilterApplication: targetPkg is null"

    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1be
    .catchall {:try_start_1a3 .. :try_end_1be} :catchall_2e

    .line 506
    :cond_1be
    nop

    .line 673
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_1c9

    .line 674
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 506
    :cond_1c9
    return v17

    .line 508
    :cond_1ca
    :try_start_1ca
    invoke-interface {v14}, Lcom/android/server/pm/pkg/AndroidPackage;->isStaticSharedLibrary()Z

    move-result v0
    :try_end_1ce
    .catchall {:try_start_1ca .. :try_end_1ce} :catchall_2e

    if-eqz v0, :cond_1dc

    .line 510
    nop

    .line 673
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_1db

    .line 674
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 510
    :cond_1db
    return v16

    .line 514
    :cond_1dc
    :try_start_1dc
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z
    :try_end_1de
    .catchall {:try_start_1dc .. :try_end_1de} :catchall_536

    if-eqz v0, :cond_1f2

    .line 515
    :try_start_1e0
    const-string/jumbo v0, "mForceQueryable"

    const-wide/32 v1, 0x40000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_1e9
    .catchall {:try_start_1e0 .. :try_end_1e9} :catchall_1ea

    goto :goto_1f2

    .line 524
    :catchall_1ea
    move-exception v0

    move-object v4, v5

    move v1, v6

    move/from16 v21, v15

    move v15, v7

    goto/16 :goto_53c

    .line 517
    :cond_1f2
    :goto_1f2
    :try_start_1f2
    invoke-virtual {v8, v6}, Lcom/android/server/pm/AppsFilterBase;->isForceQueryable(I)Z

    move-result v0
    :try_end_1f6
    .catchall {:try_start_1f2 .. :try_end_1f6} :catchall_536

    if-eqz v0, :cond_217

    .line 518
    :try_start_1f8
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v0, :cond_201

    .line 519
    const-string v0, "force queryable"

    invoke-static {v10, v11, v0}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_201
    .catchall {:try_start_1f8 .. :try_end_201} :catchall_1ea

    .line 521
    :cond_201
    nop

    .line 524
    :try_start_202
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_20c

    .line 525
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_20c
    .catchall {:try_start_202 .. :try_end_20c} :catchall_2e

    .line 673
    :cond_20c
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_216

    .line 674
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 521
    :cond_216
    return v16

    .line 524
    :cond_217
    :try_start_217
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_221

    .line 525
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_221
    .catchall {:try_start_217 .. :try_end_221} :catchall_2e

    .line 529
    :cond_221
    :try_start_221
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z
    :try_end_223
    .catchall {:try_start_221 .. :try_end_223} :catchall_524

    if-eqz v0, :cond_237

    .line 530
    :try_start_225
    const-string/jumbo v0, "mQueriesViaPackage"

    const-wide/32 v1, 0x40000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_22e
    .catchall {:try_start_225 .. :try_end_22e} :catchall_22f

    goto :goto_237

    .line 539
    :catchall_22f
    move-exception v0

    move-object v4, v5

    move v1, v6

    move/from16 v21, v15

    move v15, v7

    goto/16 :goto_52a

    .line 532
    :cond_237
    :goto_237
    :try_start_237
    invoke-virtual {v8, v7, v6}, Lcom/android/server/pm/AppsFilterBase;->isQueryableViaPackage(II)Z

    move-result v0
    :try_end_23b
    .catchall {:try_start_237 .. :try_end_23b} :catchall_524

    if-eqz v0, :cond_25d

    .line 533
    :try_start_23d
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v0, :cond_247

    .line 534
    const-string/jumbo v0, "queries package"

    invoke-static {v10, v11, v0}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_247
    .catchall {:try_start_23d .. :try_end_247} :catchall_22f

    .line 536
    :cond_247
    nop

    .line 539
    :try_start_248
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_252

    .line 540
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_252
    .catchall {:try_start_248 .. :try_end_252} :catchall_2e

    .line 673
    :cond_252
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_25c

    .line 674
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 536
    :cond_25c
    return v16

    .line 539
    :cond_25d
    :try_start_25d
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_267

    .line 540
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_267
    .catchall {:try_start_25d .. :try_end_267} :catchall_2e

    .line 544
    :cond_267
    :try_start_267
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z
    :try_end_269
    .catchall {:try_start_267 .. :try_end_269} :catchall_512

    if-eqz v0, :cond_27d

    .line 545
    :try_start_26b
    const-string/jumbo v0, "mQueriesViaComponent"

    const-wide/32 v1, 0x40000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_274
    .catchall {:try_start_26b .. :try_end_274} :catchall_275

    goto :goto_27d

    .line 565
    :catchall_275
    move-exception v0

    move-object v4, v5

    move v1, v6

    move/from16 v21, v15

    move v15, v7

    goto/16 :goto_518

    .line 547
    :cond_27d
    :goto_27d
    :try_start_27d
    iget-object v0, v8, Lcom/android/server/pm/AppsFilterBase;->mQueriesViaComponentRequireRecompute:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0
    :try_end_283
    .catchall {:try_start_27d .. :try_end_283} :catchall_512

    const-string/jumbo v3, "queries component"

    if-nez v0, :cond_2b3

    .line 548
    :try_start_288
    invoke-virtual {v8, v7, v6}, Lcom/android/server/pm/AppsFilterBase;->isQueryableViaComponent(II)Z

    move-result v0

    if-eqz v0, :cond_2ab

    .line 549
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v0, :cond_295

    .line 550
    invoke-static {v10, v11, v3}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_295
    .catchall {:try_start_288 .. :try_end_295} :catchall_275

    .line 552
    :cond_295
    nop

    .line 565
    :try_start_296
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_2a0

    .line 566
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_2a0
    .catchall {:try_start_296 .. :try_end_2a0} :catchall_2e

    .line 673
    :cond_2a0
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_2aa

    .line 674
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 552
    :cond_2aa
    return v16

    .line 548
    :cond_2ab
    move-object/from16 v19, v5

    move/from16 v20, v6

    move/from16 v21, v15

    move v15, v7

    goto :goto_2f2

    .line 555
    :cond_2b3
    :try_start_2b3
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/Computer;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v2
    :try_end_2b7
    .catchall {:try_start_2b3 .. :try_end_2b7} :catchall_512

    move-object/from16 v1, p0

    move-object v0, v3

    move-object v3, v13

    move-object v4, v5

    move-object/from16 v19, v5

    .end local v5    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .local v19, "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    move-object v5, v14

    move/from16 v20, v6

    .end local v6    # "targetAppId":I
    .local v20, "targetAppId":I
    move v6, v7

    move/from16 v21, v15

    move v15, v7

    .end local v7    # "callingAppId":I
    .local v15, "callingAppId":I
    .local v21, "featureEnabled":Z
    move/from16 v7, v20

    :try_start_2c7
    invoke-virtual/range {v1 .. v7}, Lcom/android/server/pm/AppsFilterBase;->isQueryableViaComponentWhenRequireRecompute(Landroid/util/ArrayMap;Lcom/android/server/pm/pkg/PackageStateInternal;Landroid/util/ArraySet;Lcom/android/server/pm/pkg/AndroidPackage;II)Z

    move-result v1
    :try_end_2cb
    .catchall {:try_start_2c7 .. :try_end_2cb} :catchall_50c

    if-eqz v1, :cond_2f2

    .line 558
    :try_start_2cd
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v1, :cond_2dc

    .line 559
    invoke-static {v10, v11, v0}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_2d4
    .catchall {:try_start_2cd .. :try_end_2d4} :catchall_2d5

    goto :goto_2dc

    .line 565
    :catchall_2d5
    move-exception v0

    move-object/from16 v4, v19

    move/from16 v1, v20

    goto/16 :goto_518

    .line 561
    :cond_2dc
    :goto_2dc
    nop

    .line 565
    :try_start_2dd
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_2e7

    .line 566
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_2e7
    .catchall {:try_start_2dd .. :try_end_2e7} :catchall_2e

    .line 673
    :cond_2e7
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_2f1

    .line 674
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 561
    :cond_2f1
    return v16

    .line 565
    :cond_2f2
    :goto_2f2
    :try_start_2f2
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_2fc

    .line 566
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_2fc
    .catchall {:try_start_2f2 .. :try_end_2fc} :catchall_2e

    .line 571
    :cond_2fc
    :try_start_2fc
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z
    :try_end_2fe
    .catchall {:try_start_2fc .. :try_end_2fe} :catchall_4fb

    if-eqz v0, :cond_311

    .line 572
    :try_start_300
    const-string/jumbo v0, "mImplicitlyQueryable"

    const-wide/32 v1, 0x40000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_309
    .catchall {:try_start_300 .. :try_end_309} :catchall_30a

    goto :goto_311

    .line 582
    :catchall_30a
    move-exception v0

    move-object/from16 v4, v19

    move/from16 v1, v20

    goto/16 :goto_500

    .line 574
    :cond_311
    :goto_311
    move/from16 v1, v20

    .end local v20    # "targetAppId":I
    .local v1, "targetAppId":I
    :try_start_313
    invoke-static {v12, v1}, Landroid/os/UserHandle;->getUid(II)I

    move-result v0

    .line 575
    .local v0, "targetUid":I
    invoke-virtual {v8, v9, v0}, Lcom/android/server/pm/AppsFilterBase;->isImplicitlyQueryable(II)Z

    move-result v2
    :try_end_31b
    .catchall {:try_start_313 .. :try_end_31b} :catchall_4f7

    if-eqz v2, :cond_343

    .line 576
    :try_start_31d
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v2, :cond_32d

    .line 577
    const-string/jumbo v2, "implicitly queryable for user"

    invoke-static {v10, v11, v2}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_327
    .catchall {:try_start_31d .. :try_end_327} :catchall_328

    goto :goto_32d

    .line 582
    .end local v0    # "targetUid":I
    :catchall_328
    move-exception v0

    move-object/from16 v4, v19

    goto/16 :goto_500

    .line 579
    .restart local v0    # "targetUid":I
    :cond_32d
    :goto_32d
    nop

    .line 582
    :try_start_32e
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_338

    .line 583
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_338
    .catchall {:try_start_32e .. :try_end_338} :catchall_2e

    .line 673
    :cond_338
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_342

    .line 674
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 579
    :cond_342
    return v16

    .line 575
    :cond_343
    nop

    .line 582
    .end local v0    # "targetUid":I
    :try_start_344
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_34e

    .line 583
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_34e
    .catchall {:try_start_344 .. :try_end_34e} :catchall_2e

    .line 588
    :cond_34e
    :try_start_34e
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z
    :try_end_350
    .catchall {:try_start_34e .. :try_end_350} :catchall_4e8

    if-eqz v0, :cond_361

    .line 589
    :try_start_352
    const-string/jumbo v0, "mRetainedImplicitlyQueryable"

    const-wide/32 v2, 0x40000

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_35b
    .catchall {:try_start_352 .. :try_end_35b} :catchall_35c

    goto :goto_361

    .line 600
    :catchall_35c
    move-exception v0

    move-object/from16 v4, v19

    goto/16 :goto_4eb

    .line 591
    :cond_361
    :goto_361
    :try_start_361
    invoke-static {v12, v1}, Landroid/os/UserHandle;->getUid(II)I

    move-result v0

    .line 592
    .restart local v0    # "targetUid":I
    invoke-virtual {v8, v9, v0}, Lcom/android/server/pm/AppsFilterBase;->isRetainedImplicitlyQueryable(II)Z

    move-result v2
    :try_end_369
    .catchall {:try_start_361 .. :try_end_369} :catchall_4e8

    if-eqz v2, :cond_38b

    .line 593
    :try_start_36b
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v2, :cond_375

    .line 594
    const-string/jumbo v2, "retained implicitly queryable for user"

    invoke-static {v10, v11, v2}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_375
    .catchall {:try_start_36b .. :try_end_375} :catchall_35c

    .line 597
    :cond_375
    nop

    .line 600
    :try_start_376
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_380

    .line 601
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_380
    .catchall {:try_start_376 .. :try_end_380} :catchall_2e

    .line 673
    :cond_380
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_38a

    .line 674
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 597
    :cond_38a
    return v16

    .line 592
    :cond_38b
    nop

    .line 600
    .end local v0    # "targetUid":I
    :try_start_38c
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_396

    .line 601
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_396
    .catchall {:try_start_38c .. :try_end_396} :catchall_2e

    .line 606
    :cond_396
    :try_start_396
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z
    :try_end_398
    .catchall {:try_start_396 .. :try_end_398} :catchall_3fb

    if-eqz v0, :cond_3a9

    .line 607
    :try_start_39a
    const-string/jumbo v0, "mOverlayReferenceMapper"

    const-wide/32 v2, 0x40000

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_3a3
    .catchall {:try_start_39a .. :try_end_3a3} :catchall_3a4

    goto :goto_3a9

    .line 634
    :catchall_3a4
    move-exception v0

    move-object/from16 v4, v19

    goto/16 :goto_4dc

    .line 609
    :cond_3a9
    :goto_3a9
    :try_start_3a9
    invoke-interface {v14}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 610
    .local v0, "targetName":Ljava/lang/String;
    invoke-virtual/range {v19 .. v19}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_400

    .line 611
    invoke-virtual/range {v19 .. v19}, Landroid/util/ArraySet;->size()I

    move-result v2
    :try_end_3b7
    .catchall {:try_start_3a9 .. :try_end_3b7} :catchall_3fb

    .line 612
    .local v2, "size":I
    const/4 v3, 0x0

    .local v3, "index":I
    :goto_3b8
    if-ge v3, v2, :cond_3f8

    .line 613
    move-object/from16 v4, v19

    .end local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .local v4, "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    :try_start_3bc
    invoke-virtual {v4, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 614
    .local v5, "pkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    iget-object v6, v8, Lcom/android/server/pm/AppsFilterBase;->mOverlayReferenceMapper:Lcom/android/server/om/OverlayReferenceMapper;

    .line 615
    invoke-interface {v5}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 614
    invoke-virtual {v6, v0, v7}, Lcom/android/server/om/OverlayReferenceMapper;->isValidActor(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3f2

    .line 616
    sget-boolean v6, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v6, :cond_3dc

    .line 617
    const-string/jumbo v6, "matches shared user of package that acts on target of overlay"

    invoke-static {v13, v11, v6}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_3d8
    .catchall {:try_start_3bc .. :try_end_3d8} :catchall_3d9

    goto :goto_3dc

    .line 634
    .end local v0    # "targetName":Ljava/lang/String;
    .end local v2    # "size":I
    .end local v3    # "index":I
    .end local v5    # "pkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    :catchall_3d9
    move-exception v0

    goto/16 :goto_4dc

    .line 621
    .restart local v0    # "targetName":Ljava/lang/String;
    .restart local v2    # "size":I
    .restart local v3    # "index":I
    .restart local v5    # "pkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    :cond_3dc
    :goto_3dc
    nop

    .line 634
    :try_start_3dd
    sget-boolean v6, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v6, :cond_3e7

    .line 635
    const-wide/32 v6, 0x40000

    invoke-static {v6, v7}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_3e7
    .catchall {:try_start_3dd .. :try_end_3e7} :catchall_2e

    .line 673
    :cond_3e7
    sget-boolean v6, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v6, :cond_3f1

    .line 674
    const-wide/32 v6, 0x40000

    invoke-static {v6, v7}, Landroid/os/Trace;->traceEnd(J)V

    .line 621
    :cond_3f1
    return v16

    .line 614
    :cond_3f2
    nop

    .line 612
    .end local v5    # "pkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v19, v4

    goto :goto_3b8

    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    :cond_3f8
    move-object/from16 v4, v19

    .line 624
    .end local v2    # "size":I
    .end local v3    # "index":I
    .end local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    goto :goto_42d

    .line 634
    .end local v0    # "targetName":Ljava/lang/String;
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    :catchall_3fb
    move-exception v0

    move-object/from16 v4, v19

    .end local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    goto/16 :goto_4dc

    .line 625
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v0    # "targetName":Ljava/lang/String;
    .restart local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    :cond_400
    move-object/from16 v4, v19

    .end local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    :try_start_402
    iget-object v2, v8, Lcom/android/server/pm/AppsFilterBase;->mOverlayReferenceMapper:Lcom/android/server/om/OverlayReferenceMapper;

    .line 626
    invoke-interface {v13}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 625
    invoke-virtual {v2, v0, v3}, Lcom/android/server/om/OverlayReferenceMapper;->isValidActor(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_42d

    .line 627
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v2, :cond_417

    .line 628
    const-string v2, "acts on target of overlay"

    invoke-static {v13, v11, v2}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_417
    .catchall {:try_start_402 .. :try_end_417} :catchall_3d9

    .line 630
    :cond_417
    nop

    .line 634
    :try_start_418
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_422

    .line 635
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_422
    .catchall {:try_start_418 .. :try_end_422} :catchall_2e

    .line 673
    :cond_422
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_42c

    .line 674
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 630
    :cond_42c
    return v16

    .line 634
    .end local v0    # "targetName":Ljava/lang/String;
    :cond_42d
    :goto_42d
    :try_start_42d
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_437

    .line 635
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_437
    .catchall {:try_start_42d .. :try_end_437} :catchall_2e

    .line 640
    :cond_437
    :try_start_437
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_448

    .line 641
    const-string/jumbo v0, "mQueryableViaUsesLibrary"

    const-wide/32 v2, 0x40000

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    goto :goto_448

    .line 650
    :catchall_445
    move-exception v0

    goto/16 :goto_4d0

    .line 643
    :cond_448
    :goto_448
    invoke-virtual {v8, v15, v1}, Lcom/android/server/pm/AppsFilterBase;->isQueryableViaUsesLibrary(II)Z

    move-result v0

    if-eqz v0, :cond_46e

    .line 644
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v0, :cond_458

    .line 645
    const-string/jumbo v0, "queryable for library users"

    invoke-static {v10, v11, v0}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_458
    .catchall {:try_start_437 .. :try_end_458} :catchall_445

    .line 647
    :cond_458
    nop

    .line 650
    :try_start_459
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_463

    .line 651
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_463
    .catchall {:try_start_459 .. :try_end_463} :catchall_2e

    .line 673
    :cond_463
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_46d

    .line 674
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 647
    :cond_46d
    return v16

    .line 650
    :cond_46e
    :try_start_46e
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_478

    .line 651
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_478
    .catchall {:try_start_46e .. :try_end_478} :catchall_2e

    .line 656
    :cond_478
    :try_start_478
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_488

    .line 657
    const-string/jumbo v0, "mQueryableViaUsesPermission"

    const-wide/32 v2, 0x40000

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    goto :goto_488

    .line 666
    :catchall_486
    move-exception v0

    goto :goto_4c4

    .line 659
    :cond_488
    :goto_488
    invoke-virtual {v8, v15, v1}, Lcom/android/server/pm/AppsFilterBase;->isQueryableViaUsesPermission(II)Z

    move-result v0

    if-eqz v0, :cond_4ae

    .line 660
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v0, :cond_498

    .line 661
    const-string/jumbo v0, "queryable for permission users"

    invoke-static {v10, v11, v0}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_498
    .catchall {:try_start_478 .. :try_end_498} :catchall_486

    .line 663
    :cond_498
    nop

    .line 666
    :try_start_499
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_4a3

    .line 667
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_4a3
    .catchall {:try_start_499 .. :try_end_4a3} :catchall_2e

    .line 673
    :cond_4a3
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_4ad

    .line 674
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 663
    :cond_4ad
    return v16

    .line 666
    :cond_4ae
    :try_start_4ae
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_4b8

    .line 667
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_4b8
    .catchall {:try_start_4ae .. :try_end_4b8} :catchall_2e

    .line 671
    :cond_4b8
    nop

    .line 673
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_4c3

    .line 674
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 671
    :cond_4c3
    return v17

    .line 666
    :goto_4c4
    :try_start_4c4
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_4ce

    .line 667
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 669
    :cond_4ce
    nop

    .end local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .end local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local p2    # "callingUid":I
    .end local p3    # "callingSetting":Ljava/lang/Object;
    .end local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p5    # "targetUserId":I
    throw v0

    .line 650
    .restart local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .restart local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local p2    # "callingUid":I
    .restart local p3    # "callingSetting":Ljava/lang/Object;
    .restart local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p5    # "targetUserId":I
    :goto_4d0
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_4da

    .line 651
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 653
    :cond_4da
    nop

    .end local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .end local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local p2    # "callingUid":I
    .end local p3    # "callingSetting":Ljava/lang/Object;
    .end local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p5    # "targetUserId":I
    throw v0

    .line 634
    .restart local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .restart local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local p2    # "callingUid":I
    .restart local p3    # "callingSetting":Ljava/lang/Object;
    .restart local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p5    # "targetUserId":I
    :goto_4dc
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_4e6

    .line 635
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 637
    :cond_4e6
    nop

    .end local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .end local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local p2    # "callingUid":I
    .end local p3    # "callingSetting":Ljava/lang/Object;
    .end local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p5    # "targetUserId":I
    throw v0

    .line 600
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .restart local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local p2    # "callingUid":I
    .restart local p3    # "callingSetting":Ljava/lang/Object;
    .restart local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p5    # "targetUserId":I
    :catchall_4e8
    move-exception v0

    move-object/from16 v4, v19

    .end local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    :goto_4eb
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_4f5

    .line 601
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 603
    :cond_4f5
    nop

    .end local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .end local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local p2    # "callingUid":I
    .end local p3    # "callingSetting":Ljava/lang/Object;
    .end local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p5    # "targetUserId":I
    throw v0

    .line 582
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .restart local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local p2    # "callingUid":I
    .restart local p3    # "callingSetting":Ljava/lang/Object;
    .restart local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p5    # "targetUserId":I
    :catchall_4f7
    move-exception v0

    move-object/from16 v4, v19

    .end local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    goto :goto_500

    .end local v1    # "targetAppId":I
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v20    # "targetAppId":I
    :catchall_4fb
    move-exception v0

    move-object/from16 v4, v19

    move/from16 v1, v20

    .end local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v20    # "targetAppId":I
    .restart local v1    # "targetAppId":I
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    :goto_500
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_50a

    .line 583
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 585
    :cond_50a
    nop

    .end local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .end local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local p2    # "callingUid":I
    .end local p3    # "callingSetting":Ljava/lang/Object;
    .end local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p5    # "targetUserId":I
    throw v0

    .line 565
    .end local v1    # "targetAppId":I
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v20    # "targetAppId":I
    .restart local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .restart local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local p2    # "callingUid":I
    .restart local p3    # "callingSetting":Ljava/lang/Object;
    .restart local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p5    # "targetUserId":I
    :catchall_50c
    move-exception v0

    move-object/from16 v4, v19

    move/from16 v1, v20

    .end local v19    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v20    # "targetAppId":I
    .restart local v1    # "targetAppId":I
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    goto :goto_518

    .end local v1    # "targetAppId":I
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v21    # "featureEnabled":Z
    .local v5, "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v6    # "targetAppId":I
    .restart local v7    # "callingAppId":I
    .local v15, "featureEnabled":Z
    :catchall_512
    move-exception v0

    move-object v4, v5

    move v1, v6

    move/from16 v21, v15

    move v15, v7

    .end local v5    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v6    # "targetAppId":I
    .end local v7    # "callingAppId":I
    .restart local v1    # "targetAppId":I
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .local v15, "callingAppId":I
    .restart local v21    # "featureEnabled":Z
    :goto_518
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_522

    .line 566
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 568
    :cond_522
    nop

    .end local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .end local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local p2    # "callingUid":I
    .end local p3    # "callingSetting":Ljava/lang/Object;
    .end local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p5    # "targetUserId":I
    throw v0

    .line 539
    .end local v1    # "targetAppId":I
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v21    # "featureEnabled":Z
    .restart local v5    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v6    # "targetAppId":I
    .restart local v7    # "callingAppId":I
    .local v15, "featureEnabled":Z
    .restart local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .restart local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local p2    # "callingUid":I
    .restart local p3    # "callingSetting":Ljava/lang/Object;
    .restart local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p5    # "targetUserId":I
    :catchall_524
    move-exception v0

    move-object v4, v5

    move v1, v6

    move/from16 v21, v15

    move v15, v7

    .end local v5    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v6    # "targetAppId":I
    .end local v7    # "callingAppId":I
    .restart local v1    # "targetAppId":I
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .local v15, "callingAppId":I
    .restart local v21    # "featureEnabled":Z
    :goto_52a
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_534

    .line 540
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 542
    :cond_534
    nop

    .end local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .end local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local p2    # "callingUid":I
    .end local p3    # "callingSetting":Ljava/lang/Object;
    .end local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p5    # "targetUserId":I
    throw v0

    .line 524
    .end local v1    # "targetAppId":I
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v21    # "featureEnabled":Z
    .restart local v5    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v6    # "targetAppId":I
    .restart local v7    # "callingAppId":I
    .local v15, "featureEnabled":Z
    .restart local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .restart local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local p2    # "callingUid":I
    .restart local p3    # "callingSetting":Ljava/lang/Object;
    .restart local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p5    # "targetUserId":I
    :catchall_536
    move-exception v0

    move-object v4, v5

    move v1, v6

    move/from16 v21, v15

    move v15, v7

    .end local v5    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v6    # "targetAppId":I
    .end local v7    # "callingAppId":I
    .restart local v1    # "targetAppId":I
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .local v15, "callingAppId":I
    .restart local v21    # "featureEnabled":Z
    :goto_53c
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_546

    .line 525
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 527
    :cond_546
    nop

    .end local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .end local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local p2    # "callingUid":I
    .end local p3    # "callingSetting":Ljava/lang/Object;
    .end local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p5    # "targetUserId":I
    throw v0

    .line 494
    .end local v1    # "targetAppId":I
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v14    # "targetPkg":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v21    # "featureEnabled":Z
    .restart local v5    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .restart local v6    # "targetAppId":I
    .restart local v7    # "callingAppId":I
    .local v15, "featureEnabled":Z
    .restart local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .restart local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local p2    # "callingUid":I
    .restart local p3    # "callingSetting":Ljava/lang/Object;
    .restart local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p5    # "targetUserId":I
    :catchall_548
    move-exception v0

    move-object v4, v5

    move v1, v6

    move/from16 v21, v15

    move v15, v7

    .end local v5    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v6    # "targetAppId":I
    .end local v7    # "callingAppId":I
    .restart local v1    # "targetAppId":I
    .restart local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .local v15, "callingAppId":I
    .restart local v21    # "featureEnabled":Z
    :goto_54e
    sget-boolean v2, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v2, :cond_558

    .line 495
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 497
    :cond_558
    nop

    .end local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .end local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .end local p2    # "callingUid":I
    .end local p3    # "callingSetting":Ljava/lang/Object;
    .end local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local p5    # "targetUserId":I
    throw v0

    .line 420
    .end local v1    # "targetAppId":I
    .end local v4    # "callingSharedPkgSettings":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/pm/pkg/PackageStateInternal;>;"
    .end local v13    # "callingPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .end local v21    # "featureEnabled":Z
    .restart local v6    # "targetAppId":I
    .restart local v7    # "callingAppId":I
    .local v15, "featureEnabled":Z
    .restart local p0    # "this":Lcom/android/server/pm/AppsFilterBase;
    .restart local p1    # "snapshot":Lcom/android/server/pm/Computer;
    .restart local p2    # "callingUid":I
    .restart local p3    # "callingSetting":Ljava/lang/Object;
    .restart local p4    # "targetPkgSetting":Lcom/android/server/pm/pkg/PackageStateInternal;
    .restart local p5    # "targetUserId":I
    :cond_55a
    move v1, v6

    move/from16 v21, v15

    move v15, v7

    .line 423
    .end local v6    # "targetAppId":I
    .end local v7    # "callingAppId":I
    .restart local v1    # "targetAppId":I
    .local v15, "callingAppId":I
    .restart local v21    # "featureEnabled":Z
    :goto_55e
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_LOGGING:Z

    if-eqz v0, :cond_568

    .line 424
    const-string/jumbo v0, "same app id or core app id"

    invoke-static {v10, v11, v0}, Lcom/android/server/pm/AppsFilterBase;->log(Ljava/lang/Object;Lcom/android/server/pm/pkg/PackageStateInternal;Ljava/lang/String;)V
    :try_end_568
    .catchall {:try_start_4c4 .. :try_end_568} :catchall_2e

    .line 426
    :cond_568
    nop

    .line 673
    sget-boolean v0, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v0, :cond_573

    .line 674
    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 426
    :cond_573
    return v16

    .line 673
    .end local v1    # "targetAppId":I
    .end local v15    # "callingAppId":I
    .end local v21    # "featureEnabled":Z
    :goto_574
    sget-boolean v1, Lcom/android/server/pm/AppsFilterBase;->DEBUG_TRACING:Z

    if-eqz v1, :cond_57e

    .line 674
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 676
    :cond_57e
    throw v0
.end method

.method protected shouldFilterApplicationUsingCache(III)Z
    .registers 11
    .param p1, "callingUid"    # I
    .param p2, "appId"    # I
    .param p3, "userId"    # I

    .line 378
    iget-object v0, p0, Lcom/android/server/pm/AppsFilterBase;->mShouldFilterCache:Lcom/android/server/utils/WatchedSparseBooleanMatrix;

    invoke-virtual {v0, p1}, Lcom/android/server/utils/WatchedSparseBooleanMatrix;->indexOfKey(I)I

    move-result v0

    .line 379
    .local v0, "callingIndex":I
    const/4 v1, 0x1

    const-string v2, "AppsFilter"

    if-gez v0, :cond_20

    .line 380
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Encountered calling uid with no cached rules: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    return v1

    .line 384
    :cond_20
    invoke-static {p3, p2}, Landroid/os/UserHandle;->getUid(II)I

    move-result v3

    .line 385
    .local v3, "targetUid":I
    iget-object v4, p0, Lcom/android/server/pm/AppsFilterBase;->mShouldFilterCache:Lcom/android/server/utils/WatchedSparseBooleanMatrix;

    invoke-virtual {v4, v3}, Lcom/android/server/utils/WatchedSparseBooleanMatrix;->indexOfKey(I)I

    move-result v4

    .line 386
    .local v4, "targetIndex":I
    if-gez v4, :cond_49

    .line 387
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Encountered calling -> target with no cached rules: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " -> "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    return v1

    .line 391
    :cond_49
    iget-object v1, p0, Lcom/android/server/pm/AppsFilterBase;->mShouldFilterCache:Lcom/android/server/utils/WatchedSparseBooleanMatrix;

    invoke-virtual {v1, v0, v4}, Lcom/android/server/utils/WatchedSparseBooleanMatrix;->valueAt(II)Z

    move-result v1

    return v1
.end method
