.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;
.super Ljava/lang/Object;
.source "MdnsServiceCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;
    }
.end annotation


# static fields
.field static final NEVER_SENT_QUERY:J = -0x1L


# instance fields
.field private final mCachedServices:Landroid/util/ArrayMap;

.field private final mCallbacks:Landroid/util/ArrayMap;

.field private final mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

.field private final mHandler:Landroid/os/Handler;

.field private final mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private mNextExpirationTime:J


# direct methods
.method public static synthetic $r8$lambda$5sXty7VTYrZC3437zLKn9onHMEU(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;)Z
    .registers 1

    .line 414
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mServiceExpired:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$Aevt15BE8Mu-Asv7XD3jXipc0AY(JLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;)I
    .registers 6

    .line 240
    iget-object p2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-virtual {p2, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getMinRemainingTtl(J)J

    move-result-wide v0

    iget-object p2, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 241
    invoke-virtual {p2, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getMinRemainingTtl(J)J

    move-result-wide p0

    .line 240
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$TU0F1Hxr0y1o9b6dSyYX19Zn6mA(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V
    .registers 3

    .line 354
    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;->onServiceRecordExpired(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TuGDWEQAsxbP2I8l45GSXTx62eM(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)Ljava/util/List;
    .registers 1

    .line 254
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 4

    .line 141
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;)V
    .registers 6

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    .line 130
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCallbacks:Landroid/util/ArrayMap;

    const-wide v0, 0x7fffffffffffffffL

    .line 138
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mNextExpirationTime:J

    .line 147
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    .line 148
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    .line 149
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    return-void
.end method

.method private cachedServicesToResponses(Ljava/util/List;Z)Ljava/util/List;
    .registers 5

    .line 154
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 155
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    if-eqz p2, :cond_1c

    .line 156
    iget-boolean v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mServiceExpired:Z

    if-eqz v1, :cond_1c

    goto :goto_9

    .line 157
    :cond_1c
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_22
    return-object p0
.end method

.method private static findMatchedCachedService(Ljava/util/List;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;
    .registers 5

    const/4 v0, 0x0

    .line 202
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1d

    .line 203
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    .line 204
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    return-object v1

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1d
    const/4 p0, 0x0

    return-object p0
.end method

.method public static findMatchedResponse(Ljava/util/List;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;
    .registers 5

    const/4 v0, 0x0

    .line 191
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1b

    .line 192
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 193
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    return-object v1

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method private getNextExpirationTime(J)J
    .registers 11

    .line 405
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 406
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    const-wide v1, 0x7fffffffffffffffL

    if-eqz v0, :cond_13

    return-wide v1

    :cond_13
    const/4 v0, 0x0

    move-wide v3, v1

    .line 411
    :goto_15
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    if-ge v0, v5, :cond_45

    .line 412
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {v5, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 413
    new-instance v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v5, v6}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->indexOf(Ljava/util/List;Ljava/util/function/Predicate;)I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :cond_32

    goto :goto_42

    .line 417
    :cond_32
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    iget-object v5, v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-virtual {v5, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getMinRemainingTtl(J)J

    move-result-wide v5

    .line 416
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    :goto_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_45
    cmp-long p0, v3, v1

    if-nez p0, :cond_4a

    return-wide v1

    :cond_4a
    add-long/2addr p1, v3

    return-wide p1
.end method

.method static insertServiceAndSortList(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;J)V
    .registers 5

    .line 238
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda3;-><init>(J)V

    invoke-static {p0, p1, v0}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result p2

    if-ltz p2, :cond_c

    goto :goto_f

    :cond_c
    neg-int p2, p2

    add-int/lit8 p2, p2, -0x1

    .line 242
    :goto_f
    invoke-interface {p0, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method

.method private maybeRemoveExpiredServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;J)V
    .registers 6

    .line 459
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 460
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mNextExpirationTime:J

    cmp-long v0, p2, v0

    if-gez v0, :cond_c

    return-void

    .line 465
    :cond_c
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->removeExpiredServicesAndNotifyListeners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;J)V

    return-void
.end method

.method private notifyServiceExpired(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V
    .registers 5

    .line 349
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;

    if-nez p1, :cond_b

    return-void

    .line 354
    :cond_b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private removeExpiredServices(Ljava/util/List;JZ)Ljava/util/List;
    .registers 12

    .line 359
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 360
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    .line 362
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 363
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    .line 366
    iget-object v3, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasServiceRecord()Z

    move-result v3

    if-eqz v3, :cond_3e

    iget-object v3, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 367
    invoke-virtual {v3, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getMinRemainingTtl(J)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_2b

    goto :goto_3e

    :cond_2b
    const/4 v1, 0x1

    if-eqz p4, :cond_37

    .line 375
    iput-boolean v1, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mServiceExpired:Z

    .line 377
    invoke-virtual {v2, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->isServiceQueriedAfterLastUpdate(J)Z

    move-result v3

    if-nez v3, :cond_37

    goto :goto_a

    .line 382
    :cond_37
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 383
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_3e
    :goto_3e
    if-eqz v1, :cond_46

    .line 388
    invoke-direct {p0, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getNextExpirationTime(J)J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mNextExpirationTime:J

    :cond_46
    return-object v0
.end method


# virtual methods
.method public addOrUpdateService(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V
    .registers 6

    .line 252
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 253
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 257
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v0

    .line 256
    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->findMatchedCachedService(Ljava/util/List;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    move-result-object v0

    .line 258
    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 260
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    invoke-direct {v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    .line 261
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean p2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsExpiredServicesRemovalEnabled:Z

    if-eqz p2, :cond_38

    .line 262
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v1

    .line 264
    invoke-static {p1, v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->insertServiceAndSortList(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;J)V

    .line 266
    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getNextExpirationTime(J)J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mNextExpirationTime:J

    return-void

    .line 268
    :cond_38
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 9

    .line 521
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    const/4 v0, 0x0

    .line 523
    :goto_6
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_74

    .line 524
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    .line 525
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 526
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_34
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    .line 527
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  Response{ "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " } Expired="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mServiceExpired:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " FirstQueryTimeAfterLastUpdate="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mFirstQueryTimeAfterLastUpdate:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_34

    .line 532
    :cond_6e
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_74
    return-void
.end method

.method public getCachedService(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;
    .registers 6

    .line 221
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 222
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsExpiredServicesRemovalEnabled:Z

    if-eqz v0, :cond_14

    .line 223
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v0

    invoke-direct {p0, p2, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->maybeRemoveExpiredServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;J)V

    .line 225
    :cond_14
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {p0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const/4 p2, 0x0

    if-nez p0, :cond_20

    return-object p2

    .line 229
    :cond_20
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->findMatchedCachedService(Ljava/util/List;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    move-result-object p0

    if-eqz p0, :cond_34

    if-eqz p3, :cond_2c

    .line 230
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mServiceExpired:Z

    if-nez p1, :cond_34

    .line 231
    :cond_2c
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    return-object p1

    :cond_34
    return-object p2
.end method

.method public getCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Z)Ljava/util/List;
    .registers 5

    .line 171
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 172
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsExpiredServicesRemovalEnabled:Z

    if-eqz v0, :cond_14

    .line 173
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->maybeRemoveExpiredServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;J)V

    .line 175
    :cond_14
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 176
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    .line 177
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->cachedServicesToResponses(Ljava/util/List;Z)Ljava/util/List;

    move-result-object p0

    .line 176
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 179
    :cond_2d
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method getCurrentExpiredTime()J
    .registers 3

    .line 514
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mNextExpirationTime:J

    return-wide v0
.end method

.method getFirstQueryTimeAfterLastUpdate(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)J
    .registers 5

    .line 494
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 495
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {p0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const-wide/16 v0, -0x1

    if-nez p0, :cond_12

    return-wide v0

    .line 499
    :cond_12
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->findMatchedCachedService(Ljava/util/List;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    move-result-object p0

    if-eqz p0, :cond_1b

    .line 501
    iget-wide p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mFirstQueryTimeAfterLastUpdate:J

    return-wide p0

    :cond_1b
    return-wide v0
.end method

.method public registerServiceExpiredCallback(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;)V
    .registers 4

    .line 333
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 334
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeExpiredServicesAndNotifyListeners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;J)V
    .registers 6

    .line 430
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 431
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_10

    goto :goto_41

    .line 437
    :cond_10
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsOptimizedExpiredServiceRemovalEnabled:Z

    invoke-direct {p0, v0, p2, p3, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->removeExpiredServices(Ljava/util/List;JZ)Ljava/util/List;

    move-result-object p2

    .line 440
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_1f

    goto :goto_41

    .line 445
    :cond_1f
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_23
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_36

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    .line 446
    iget-object p3, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    const/4 v1, 0x0

    invoke-direct {p0, p1, p3, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->notifyServiceExpired(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    goto :goto_23

    .line 450
    :cond_36
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_41

    .line 451
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_41
    :goto_41
    return-void
.end method

.method public removeService(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;
    .registers 8

    .line 280
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 281
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_11

    return-object v1

    .line 285
    :cond_11
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 287
    :cond_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_31

    .line 288
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    .line 289
    iget-object v4, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_15

    .line 290
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_32

    :cond_31
    move-object v3, v1

    .line 296
    :goto_32
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsExpiredServicesRemovalEnabled:Z

    if-eqz p1, :cond_4f

    .line 298
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_43

    .line 299
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {p1, p2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    :cond_43
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getNextExpirationTime(J)J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mNextExpirationTime:J

    :cond_4f
    if-nez v3, :cond_52

    return-object v1

    .line 304
    :cond_52
    iget-object p0, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    return-object p0
.end method

.method public removeServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V
    .registers 4

    .line 313
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 315
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_e

    return-void

    .line 319
    :cond_e
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getNextExpirationTime(J)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mNextExpirationTime:J

    return-void
.end method

.method public unregisterServiceExpiredCallback(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V
    .registers 3

    .line 343
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 344
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public updateFirstQueryTimeForCachedServices(Ljava/lang/String;Ljava/util/Collection;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;J)V
    .registers 10

    .line 477
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 478
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->mCachedServices:Landroid/util/ArrayMap;

    invoke-virtual {p0, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-nez p0, :cond_10

    goto :goto_34

    .line 483
    :cond_10
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_14
    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_34

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    .line 484
    iget-wide v0, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mFirstQueryTimeAfterLastUpdate:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_29

    goto :goto_14

    .line 485
    :cond_29
    iget-object v0, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mService:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    invoke-static {v0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->responseMatchesInstanceNameAndSubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Ljava/lang/String;Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 487
    iput-wide p4, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;->mFirstQueryTimeAfterLastUpdate:J

    goto :goto_14

    :cond_34
    :goto_34
    return-void
.end method
