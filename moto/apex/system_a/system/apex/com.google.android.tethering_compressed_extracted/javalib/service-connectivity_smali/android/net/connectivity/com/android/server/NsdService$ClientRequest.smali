.class abstract Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "ClientRequest"
.end annotation


# instance fields
.field private mCachedServiceExpiredCount:I

.field private mFoundServiceCount:I

.field private mIsServiceFromCache:Z

.field private mLostServiceCount:I

.field private mSentQueryCount:I

.field private final mServices:Ljava/util/Set;

.field private final mStartTimeMs:J

.field private final mTransactionId:I

.field mUsingFallbackPermission:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmStartTimeMs(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mStartTimeMs:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mTransactionId:I

    return p0
.end method

.method private constructor <init>(IJZ)V
    .registers 7

    .line 3412
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 3403
    iput v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mFoundServiceCount:I

    .line 3404
    iput v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mLostServiceCount:I

    .line 3405
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mServices:Ljava/util/Set;

    .line 3406
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mIsServiceFromCache:Z

    .line 3407
    iput v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mSentQueryCount:I

    .line 3408
    iput v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mCachedServiceExpiredCount:I

    .line 3413
    iput p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mTransactionId:I

    .line 3414
    iput-wide p2, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mStartTimeMs:J

    .line 3415
    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mUsingFallbackPermission:Z

    return-void
.end method

.method synthetic constructor <init>(IJZLandroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;-><init>(IJZ)V

    return-void
.end method


# virtual methods
.method public calculateRequestDurationMs(J)J
    .registers 5

    .line 3419
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mStartTimeMs:J

    sub-long/2addr p1, v0

    return-wide p1
.end method

.method getCachedServiceExpiredCount()I
    .registers 1

    .line 3465
    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mCachedServiceExpiredCount:I

    return p0
.end method

.method public getFoundServiceCount()I
    .registers 1

    .line 3437
    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mFoundServiceCount:I

    return p0
.end method

.method public getLostServiceCount()I
    .registers 1

    .line 3441
    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mLostServiceCount:I

    return p0
.end method

.method protected abstract getRequestDescriptor()Ljava/lang/String;
.end method

.method public getSentQueryCount()I
    .registers 1

    .line 3461
    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mSentQueryCount:I

    return p0
.end method

.method public getServicesCount()I
    .registers 1

    .line 3445
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mServices:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    return p0
.end method

.method public isServiceFromCache()Z
    .registers 1

    .line 3453
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mIsServiceFromCache:Z

    return p0
.end method

.method public onQuerySent()V
    .registers 2

    .line 3457
    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mSentQueryCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mSentQueryCount:I

    return-void
.end method

.method public onServiceFound(Ljava/lang/String;)V
    .registers 4

    .line 3423
    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mFoundServiceCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mFoundServiceCount:I

    .line 3424
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mServices:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_15

    .line 3425
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mServices:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_15
    return-void
.end method

.method onServiceLost(I)V
    .registers 3

    .line 3430
    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mLostServiceCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mLostServiceCount:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_f

    .line 3432
    iget p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mCachedServiceExpiredCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mCachedServiceExpiredCount:I

    :cond_f
    return-void
.end method

.method public setServiceFromCache(Z)V
    .registers 2

    .line 3449
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mIsServiceFromCache:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 3471
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->getRequestDescriptor()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mTransactionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", startTime "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mStartTimeMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", foundServices "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mFoundServiceCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lostServices "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mLostServiceCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", fromCache "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mIsServiceFromCache:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", sentQueries "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mSentQueryCount:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected abstract usingLocalNetworkPermission()Z
.end method
