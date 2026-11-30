.class final Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;
.super Ljava/lang/Object;
.source "SafetyCenterRefreshTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterRefreshTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RefreshInProgress"
.end annotation


# instance fields
.field private mAnyTrackedSourceDataChanged:Z

.field private mAnyTrackedSourceErrors:Z

.field private final mId:Ljava/lang/String;

.field private final mReason:I

.field private final mSourceRefreshesInFlight:Landroid/util/ArrayMap;

.field private final mStartElapsedMillis:J

.field private final mUntrackedSourcesIds:Landroid/util/ArraySet;

.field private final mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;


# direct methods
.method static bridge synthetic -$$Nest$mclearForUser(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->clearForUser(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetDurationSinceSourceStart(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;Lcom/android/safetycenter/SafetySourceKey;)Ljava/time/Duration;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->getDurationSinceSourceStart(Lcom/android/safetycenter/SafetySourceKey;)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetDurationSinceStart(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/time/Duration;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->getDurationSinceStart()Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetId(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->getId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetReason(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->getReason()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetSourceRefreshesInFlight(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Landroid/util/ArraySet;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->getSourceRefreshesInFlight()Landroid/util/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhasAnyTrackedSourceDataChanged(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->hasAnyTrackedSourceDataChanged()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhasAnyTrackedSourceErrors(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->hasAnyTrackedSourceErrors()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misComplete(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->isComplete()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmarkSourceRefreshComplete(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;Lcom/android/safetycenter/SafetySourceKey;ZZ)Ljava/time/Duration;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->markSourceRefreshComplete(Lcom/android/safetycenter/SafetySourceKey;ZZ)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mmarkSourceRefreshInFlight(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;Lcom/android/safetycenter/SafetySourceKey;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->markSourceRefreshInFlight(Lcom/android/safetycenter/SafetySourceKey;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;ILcom/android/safetycenter/UserProfileGroup;Landroid/util/ArraySet;)V
    .registers 6

    .line 385
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 376
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    const/4 v0, 0x0

    .line 378
    iput-boolean v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mAnyTrackedSourceErrors:Z

    .line 379
    iput-boolean v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mAnyTrackedSourceDataChanged:Z

    .line 386
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mId:Ljava/lang/String;

    .line 387
    iput p2, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mReason:I

    .line 388
    iput-object p3, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

    .line 389
    iput-object p4, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mUntrackedSourcesIds:Landroid/util/ArraySet;

    .line 390
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mStartElapsedMillis:J

    return-void
.end method

.method private clearForUser(I)Z
    .registers 4

    .line 503
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

    invoke-virtual {v0}, Lcom/android/safetycenter/UserProfileGroup;->getProfileParentUserId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, p1, :cond_a

    return v1

    .line 507
    :cond_a
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    sub-int/2addr v0, v1

    :goto_11
    if-ltz v0, :cond_29

    .line 508
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/SafetySourceKey;

    .line 509
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result v1

    if-ne v1, p1, :cond_26

    .line 510
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    :cond_26
    add-int/lit8 v0, v0, -0x1

    goto :goto_11

    .line 513
    :cond_29
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->isComplete()Z

    move-result p0

    return p0
.end method

.method private getDurationSinceSourceStart(Lcom/android/safetycenter/SafetySourceKey;)Ljava/time/Duration;
    .registers 4

    .line 415
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 419
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method private getDurationSinceStart()Ljava/time/Duration;
    .registers 5

    .line 410
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mStartElapsedMillis:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method private getId()Ljava/lang/String;
    .registers 1

    .line 399
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mId:Ljava/lang/String;

    return-object p0
.end method

.method private getReason()I
    .registers 1

    .line 405
    iget p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mReason:I

    return p0
.end method

.method private getSourceRefreshesInFlight()Landroid/util/ArraySet;
    .registers 2

    .line 424
    new-instance v0, Landroid/util/ArraySet;

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private hasAnyTrackedSourceDataChanged()Z
    .registers 1

    .line 434
    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mAnyTrackedSourceDataChanged:Z

    return p0
.end method

.method private hasAnyTrackedSourceErrors()Z
    .registers 1

    .line 429
    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mAnyTrackedSourceErrors:Z

    return p0
.end method

.method private isComplete()Z
    .registers 1

    .line 517
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result p0

    return p0
.end method

.method private isTracked(Lcom/android/safetycenter/SafetySourceKey;)Z
    .registers 2

    .line 495
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mUntrackedSourcesIds:Landroid/util/ArraySet;

    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private markSourceRefreshComplete(Lcom/android/safetycenter/SafetySourceKey;ZZ)Ljava/time/Duration;
    .registers 10

    .line 463
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 465
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->isTracked(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result v1

    .line 466
    iget-boolean v2, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mAnyTrackedSourceErrors:Z

    if-eqz v1, :cond_14

    if-nez p2, :cond_14

    const/4 v3, 0x1

    goto :goto_15

    :cond_14
    const/4 v3, 0x0

    :goto_15
    or-int/2addr v2, v3

    iput-boolean v2, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mAnyTrackedSourceErrors:Z

    .line 467
    iget-boolean v2, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mAnyTrackedSourceDataChanged:Z

    or-int/2addr v2, p3

    iput-boolean v2, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mAnyTrackedSourceDataChanged:Z

    if-nez v0, :cond_21

    const/4 v0, 0x0

    goto :goto_2e

    .line 471
    :cond_21
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    .line 472
    :goto_2e
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Refresh with id: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " completed for source id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", user id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", duration: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", successful: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", data changed: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", tracking: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", now "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    .line 489
    invoke-virtual {p0}, Landroid/util/ArrayMap;->size()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " tracked sources in flight"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 472
    const-string p1, "SafetyCenterRefreshTrac"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private markSourceRefreshInFlight(Lcom/android/safetycenter/SafetySourceKey;)V
    .registers 7

    .line 438
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->isTracked(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result v0

    .line 439
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    if-eqz v0, :cond_13

    .line 441
    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 443
    :cond_13
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Refresh with id: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " started for source id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", user id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 450
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", elapsed millis: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", tracking: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", now "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    .line 456
    invoke-virtual {p0}, Landroid/util/ArrayMap;->size()I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " tracked sources in flight"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 443
    const-string p1, "SafetyCenterRefreshTrac"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 522
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RefreshInProgress{mId=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mReason:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mUserProfileGroup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mUntrackedSourcesIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mUntrackedSourcesIds:Landroid/util/ArraySet;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSourceRefreshesInFlight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mSourceRefreshesInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mStartElapsedMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mStartElapsedMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mAnyTrackedSourceErrors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mAnyTrackedSourceErrors:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mAnyTrackedSourceDataChanged="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->mAnyTrackedSourceDataChanged:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
