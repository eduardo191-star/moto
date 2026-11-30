.class public final Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;
.super Landroid/app/appsearch/stats/BaseStats$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mBackwardsIncompatibleTypeChangeCount:I

.field public mCompatibleTypeChangeCount:I

.field public mConvertToResponseLatencyMillis:I

.field public mDatabase:Ljava/lang/String;

.field public mDeletedDocumentCount:I

.field public mDeletedTypeCount:I

.field public mDispatchChangeNotificationsLatencyMillis:I

.field public mExecutorAcquisitionLatencyMillis:I

.field public mGetObserverLatencyMillis:I

.field public mGetOldSchemaLatencyMillis:I

.field public mIndexIncompatibleTypeChangeCount:I

.field public mIsEmbeddingIndexRestored:Z

.field public mIsIntegerIndexRestored:Z

.field public mIsPackageObserved:Z

.field public mIsQualifiedIdJoinIndexRestored:Z

.field public mIsTermIndexRestored:Z

.field public mJoinIndexIncompatibleTypeChangeCount:I

.field public mNativeDocumentStoreOptimizedUpdateSchemaLatencyMillis:I

.field public mNativeDocumentStoreUpdateSchemaLatencyMillis:I

.field public mNativeIndexRestorationLatencyMillis:I

.field public mNativeSchemaStoreSetSchemaLatencyMillis:I

.field public mNativeScorablePropertyCacheRegenerationLatencyMillis:I

.field public mNewTypeCount:I

.field public mOptimizeLatencyMillis:I

.field public mPackageName:Ljava/lang/String;

.field public mPreparingChangeNotificationLatencyMillis:I

.field public mRewriteSchemaLatencyMillis:I

.field public mSchemaMigrationCallType:I

.field public mScorablePropertyIncompatibleTypeChangeCount:I

.field public mSkippedIcingInteraction:Z

.field public mStatusCode:I

.field public mTotalLatencyMillis:I

.field public mTotalNativeLatencyMillis:I

.field public mVerifyIncomingCallLatencyMillis:I

.field public mVisibilitySettingLatencyMillis:I


# virtual methods
.method public final build()Landroid/app/appsearch/stats/BaseStats;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public final setSchemaMigrationCallType(I)V
    .registers 6

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    const/4 v1, 0x2

    .line 7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    const-string v3, "schemaMigrationCallType"

    .line 12
    .line 13
    if-ltz p1, :cond_23

    .line 14
    .line 15
    if-gt p1, v1, :cond_13

    .line 16
    .line 17
    iput p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mSchemaMigrationCallType:I

    .line 18
    .line 19
    return-void

    .line 20
    :cond_13
    filled-new-array {v3, v0, v2}, [Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 25
    .line 26
    const-string v0, "%s is out of range of [%d, %d] (too high)"

    .line 27
    .line 28
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    throw p1

    .line 36
    :cond_23
    filled-new-array {v3, v0, v2}, [Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 41
    .line 42
    const-string v0, "%s is out of range of [%d, %d] (too low)"

    .line 43
    .line 44
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    throw p1
.end method
