.class public final Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;
.super Landroid/app/appsearch/stats/BaseStats;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mBackwardsIncompatibleTypeChangeCount:I

.field public final mCompatibleTypeChangeCount:I

.field public final mConvertToResponseLatencyMillis:I

.field public final mDatabase:Ljava/lang/String;

.field public final mDeletedDocumentCount:I

.field public final mDeletedTypeCount:I

.field public final mDispatchChangeNotificationsLatencyMillis:I

.field public final mExecutorAcquisitionLatencyMillis:I

.field public final mGetObserverLatencyMillis:I

.field public final mGetOldSchemaLatencyMillis:I

.field public final mIndexIncompatibleTypeChangeCount:I

.field public final mIsEmbeddingIndexRestored:Z

.field public final mIsIntegerIndexRestored:Z

.field public final mIsPackageObserved:Z

.field public final mIsQualifiedIdJoinIndexRestored:Z

.field public final mIsTermIndexRestored:Z

.field public final mJoinIndexIncompatibleTypeChangeCount:I

.field public final mNativeDocumentStoreOptimizedUpdateSchemaLatencyMillis:I

.field public final mNativeDocumentStoreUpdateSchemaLatencyMillis:I

.field public final mNativeIndexRestorationLatencyMillis:I

.field public final mNativeSchemaStoreSetSchemaLatencyMillis:I

.field public final mNativeScorablePropertyCacheRegenerationLatencyMillis:I

.field public final mNewTypeCount:I

.field public final mOptimizeLatencyMillis:I

.field public final mPackageName:Ljava/lang/String;

.field public final mPreparingChangeNotificationLatencyMillis:I

.field public final mRewriteSchemaLatencyMillis:I

.field public final mSchemaMigrationCallType:I

.field public final mScorablePropertyIncompatibleTypeChangeCount:I

.field public final mSkippedIcingInteraction:Z

.field public final mStatusCode:I

.field public final mTotalLatencyMillis:I

.field public final mTotalNativeLatencyMillis:I

.field public final mVerifyIncomingCallLatencyMillis:I

.field public final mVisibilitySettingLatencyMillis:I


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroid/app/appsearch/stats/BaseStats;-><init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mPackageName:Ljava/lang/String;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mPackageName:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mDatabase:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDatabase:Ljava/lang/String;

    .line 11
    .line 12
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mStatusCode:I

    .line 13
    .line 14
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mStatusCode:I

    .line 15
    .line 16
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mTotalLatencyMillis:I

    .line 17
    .line 18
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mTotalLatencyMillis:I

    .line 19
    .line 20
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNewTypeCount:I

    .line 21
    .line 22
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNewTypeCount:I

    .line 23
    .line 24
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mDeletedTypeCount:I

    .line 25
    .line 26
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDeletedTypeCount:I

    .line 27
    .line 28
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mCompatibleTypeChangeCount:I

    .line 29
    .line 30
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mCompatibleTypeChangeCount:I

    .line 31
    .line 32
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIndexIncompatibleTypeChangeCount:I

    .line 33
    .line 34
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIndexIncompatibleTypeChangeCount:I

    .line 35
    .line 36
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mJoinIndexIncompatibleTypeChangeCount:I

    .line 37
    .line 38
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mJoinIndexIncompatibleTypeChangeCount:I

    .line 39
    .line 40
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mScorablePropertyIncompatibleTypeChangeCount:I

    .line 41
    .line 42
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mScorablePropertyIncompatibleTypeChangeCount:I

    .line 43
    .line 44
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mBackwardsIncompatibleTypeChangeCount:I

    .line 45
    .line 46
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mBackwardsIncompatibleTypeChangeCount:I

    .line 47
    .line 48
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mDeletedDocumentCount:I

    .line 49
    .line 50
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDeletedDocumentCount:I

    .line 51
    .line 52
    iget-boolean v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIsTermIndexRestored:Z

    .line 53
    .line 54
    iput-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsTermIndexRestored:Z

    .line 55
    .line 56
    iget-boolean v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIsIntegerIndexRestored:Z

    .line 57
    .line 58
    iput-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsIntegerIndexRestored:Z

    .line 59
    .line 60
    iget-boolean v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIsEmbeddingIndexRestored:Z

    .line 61
    .line 62
    iput-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsEmbeddingIndexRestored:Z

    .line 63
    .line 64
    iget-boolean v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIsQualifiedIdJoinIndexRestored:Z

    .line 65
    .line 66
    iput-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsQualifiedIdJoinIndexRestored:Z

    .line 67
    .line 68
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mVerifyIncomingCallLatencyMillis:I

    .line 69
    .line 70
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mVerifyIncomingCallLatencyMillis:I

    .line 71
    .line 72
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 73
    .line 74
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mExecutorAcquisitionLatencyMillis:I

    .line 75
    .line 76
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mRewriteSchemaLatencyMillis:I

    .line 77
    .line 78
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mRewriteSchemaLatencyMillis:I

    .line 79
    .line 80
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mTotalNativeLatencyMillis:I

    .line 81
    .line 82
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mTotalNativeLatencyMillis:I

    .line 83
    .line 84
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNativeSchemaStoreSetSchemaLatencyMillis:I

    .line 85
    .line 86
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeSchemaStoreSetSchemaLatencyMillis:I

    .line 87
    .line 88
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNativeDocumentStoreUpdateSchemaLatencyMillis:I

    .line 89
    .line 90
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeDocumentStoreUpdateSchemaLatencyMillis:I

    .line 91
    .line 92
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNativeDocumentStoreOptimizedUpdateSchemaLatencyMillis:I

    .line 93
    .line 94
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeDocumentStoreOptimizedUpdateSchemaLatencyMillis:I

    .line 95
    .line 96
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNativeIndexRestorationLatencyMillis:I

    .line 97
    .line 98
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeIndexRestorationLatencyMillis:I

    .line 99
    .line 100
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNativeScorablePropertyCacheRegenerationLatencyMillis:I

    .line 101
    .line 102
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeScorablePropertyCacheRegenerationLatencyMillis:I

    .line 103
    .line 104
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mVisibilitySettingLatencyMillis:I

    .line 105
    .line 106
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mVisibilitySettingLatencyMillis:I

    .line 107
    .line 108
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mConvertToResponseLatencyMillis:I

    .line 109
    .line 110
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mConvertToResponseLatencyMillis:I

    .line 111
    .line 112
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mDispatchChangeNotificationsLatencyMillis:I

    .line 113
    .line 114
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDispatchChangeNotificationsLatencyMillis:I

    .line 115
    .line 116
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mOptimizeLatencyMillis:I

    .line 117
    .line 118
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mOptimizeLatencyMillis:I

    .line 119
    .line 120
    iget-boolean v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIsPackageObserved:Z

    .line 121
    .line 122
    iput-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsPackageObserved:Z

    .line 123
    .line 124
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mGetOldSchemaLatencyMillis:I

    .line 125
    .line 126
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mGetOldSchemaLatencyMillis:I

    .line 127
    .line 128
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mGetObserverLatencyMillis:I

    .line 129
    .line 130
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mGetObserverLatencyMillis:I

    .line 131
    .line 132
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mPreparingChangeNotificationLatencyMillis:I

    .line 133
    .line 134
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mPreparingChangeNotificationLatencyMillis:I

    .line 135
    .line 136
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mSchemaMigrationCallType:I

    .line 137
    .line 138
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mSchemaMigrationCallType:I

    .line 139
    .line 140
    iget-boolean p1, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mSkippedIcingInteraction:Z

    .line 141
    .line 142
    iput-boolean p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mSkippedIcingInteraction:Z

    .line 143
    .line 144
    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 40

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "SetSchemaStats {\n  packageName=%s,\n  database=%s,\n  statusCode=%d,\n  totalLatencyMillis=%d,\n  newTypeCount=%d,\n  deletedTypeCount=%d,\n  compatibleTypeChangeCount=%d,\n  indexIncompatibleTypeChangeCount=%d,\n  joinIndexIncompatibleTypeChangeCount=%d,\n  scorablePropertyIncompatibleTypeChangeCount=%d,\n  backwardsIncompatibleTypeChangeCount=%d,\n  deletedDocumentCount=%d,\n  isTermIndexRestored=%b,\n  isIntegerIndexRestored=%b,\n  isEmbeddingIndexRestored=%b,\n  isQualifiedIdJoinIndexRestored=%b,\n  verifyIncomingCallLatencyMillis=%d,\n  executorAcquisitionLatencyMillis=%d,\n  rebuildFromBundleLatencyMillis=%d,\n  rewriteSchemaLatencyMillis=%d,\n  totalNativeLatencyMillis=%d,\n  nativeSchemaStoreSetSchemaLatencyMillis=%d,\n  nativeDocumentStoreUpdateSchemaLatencyMillis=%d,\n  nativeDocumentStoreOptimizedUpdateSchemaLatencyMillis=%d,\n  nativeIndexRestorationLatencyMillis=%d,\n  nativeScorablePropertyCacheRegenerationLatencyMillis=%d,\n  visibilitySettingLatencyMillis=%d,\n  convertToResponseLatencyMillis=%d,\n  dispatchChangeNotificationsLatencyMillis=%d,\n  optimizeLatencyMillis=%d,\n  isPackageObserved=%b,\n  getOldSchemaLatencyMillis=%d,\n  getObserverLatencyMillis=%d,\n  preparingChangeNotificationLatencyMillis=%d,\n  schemaMigrationCallType=%d,\n  skippedIcingInteraction=%b,\n"

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-super {v0}, Landroid/app/appsearch/stats/BaseStats;->toString()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v2, "}"

    .line 18
    .line 19
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    iget-object v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mPackageName:Ljava/lang/String;

    .line 27
    .line 28
    iget-object v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDatabase:Ljava/lang/String;

    .line 29
    .line 30
    iget v4, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mStatusCode:I

    .line 31
    .line 32
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    iget v5, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mTotalLatencyMillis:I

    .line 37
    .line 38
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    iget v6, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNewTypeCount:I

    .line 43
    .line 44
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v6

    .line 48
    iget v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDeletedTypeCount:I

    .line 49
    .line 50
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    iget v8, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mCompatibleTypeChangeCount:I

    .line 55
    .line 56
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 57
    .line 58
    .line 59
    move-result-object v8

    .line 60
    iget v9, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIndexIncompatibleTypeChangeCount:I

    .line 61
    .line 62
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 63
    .line 64
    .line 65
    move-result-object v9

    .line 66
    iget v10, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mJoinIndexIncompatibleTypeChangeCount:I

    .line 67
    .line 68
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 69
    .line 70
    .line 71
    move-result-object v10

    .line 72
    iget v11, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mScorablePropertyIncompatibleTypeChangeCount:I

    .line 73
    .line 74
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 75
    .line 76
    .line 77
    move-result-object v11

    .line 78
    iget v12, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mBackwardsIncompatibleTypeChangeCount:I

    .line 79
    .line 80
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 81
    .line 82
    .line 83
    move-result-object v12

    .line 84
    iget v13, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDeletedDocumentCount:I

    .line 85
    .line 86
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 87
    .line 88
    .line 89
    move-result-object v13

    .line 90
    iget-boolean v14, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsTermIndexRestored:Z

    .line 91
    .line 92
    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 93
    .line 94
    .line 95
    move-result-object v14

    .line 96
    iget-boolean v15, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsIntegerIndexRestored:Z

    .line 97
    .line 98
    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 99
    .line 100
    .line 101
    move-result-object v15

    .line 102
    move-object/from16 v16, v2

    .line 103
    .line 104
    iget-boolean v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsEmbeddingIndexRestored:Z

    .line 105
    .line 106
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 107
    .line 108
    .line 109
    move-result-object v2

    .line 110
    move-object/from16 v17, v2

    .line 111
    .line 112
    iget-boolean v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsQualifiedIdJoinIndexRestored:Z

    .line 113
    .line 114
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    move-object/from16 v18, v2

    .line 119
    .line 120
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mVerifyIncomingCallLatencyMillis:I

    .line 121
    .line 122
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 123
    .line 124
    .line 125
    move-result-object v2

    .line 126
    move-object/from16 v19, v2

    .line 127
    .line 128
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mExecutorAcquisitionLatencyMillis:I

    .line 129
    .line 130
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 131
    .line 132
    .line 133
    move-result-object v2

    .line 134
    const/16 v20, 0x0

    .line 135
    .line 136
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 137
    .line 138
    .line 139
    move-result-object v20

    .line 140
    move-object/from16 v21, v2

    .line 141
    .line 142
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mRewriteSchemaLatencyMillis:I

    .line 143
    .line 144
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 145
    .line 146
    .line 147
    move-result-object v2

    .line 148
    move-object/from16 v22, v2

    .line 149
    .line 150
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mTotalNativeLatencyMillis:I

    .line 151
    .line 152
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 153
    .line 154
    .line 155
    move-result-object v2

    .line 156
    move-object/from16 v23, v2

    .line 157
    .line 158
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeSchemaStoreSetSchemaLatencyMillis:I

    .line 159
    .line 160
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 161
    .line 162
    .line 163
    move-result-object v2

    .line 164
    move-object/from16 v24, v2

    .line 165
    .line 166
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeDocumentStoreUpdateSchemaLatencyMillis:I

    .line 167
    .line 168
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 169
    .line 170
    .line 171
    move-result-object v2

    .line 172
    move-object/from16 v25, v2

    .line 173
    .line 174
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeDocumentStoreOptimizedUpdateSchemaLatencyMillis:I

    .line 175
    .line 176
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 177
    .line 178
    .line 179
    move-result-object v2

    .line 180
    move-object/from16 v26, v2

    .line 181
    .line 182
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeIndexRestorationLatencyMillis:I

    .line 183
    .line 184
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 185
    .line 186
    .line 187
    move-result-object v2

    .line 188
    move-object/from16 v27, v2

    .line 189
    .line 190
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeScorablePropertyCacheRegenerationLatencyMillis:I

    .line 191
    .line 192
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 193
    .line 194
    .line 195
    move-result-object v2

    .line 196
    move-object/from16 v28, v2

    .line 197
    .line 198
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mVisibilitySettingLatencyMillis:I

    .line 199
    .line 200
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 201
    .line 202
    .line 203
    move-result-object v2

    .line 204
    move-object/from16 v29, v2

    .line 205
    .line 206
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mConvertToResponseLatencyMillis:I

    .line 207
    .line 208
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 209
    .line 210
    .line 211
    move-result-object v2

    .line 212
    move-object/from16 v30, v2

    .line 213
    .line 214
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDispatchChangeNotificationsLatencyMillis:I

    .line 215
    .line 216
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 217
    .line 218
    .line 219
    move-result-object v2

    .line 220
    move-object/from16 v31, v2

    .line 221
    .line 222
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mOptimizeLatencyMillis:I

    .line 223
    .line 224
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 225
    .line 226
    .line 227
    move-result-object v2

    .line 228
    move-object/from16 v32, v2

    .line 229
    .line 230
    iget-boolean v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsPackageObserved:Z

    .line 231
    .line 232
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 233
    .line 234
    .line 235
    move-result-object v2

    .line 236
    move-object/from16 v33, v2

    .line 237
    .line 238
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mGetOldSchemaLatencyMillis:I

    .line 239
    .line 240
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 241
    .line 242
    .line 243
    move-result-object v2

    .line 244
    move-object/from16 v34, v2

    .line 245
    .line 246
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mGetObserverLatencyMillis:I

    .line 247
    .line 248
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 249
    .line 250
    .line 251
    move-result-object v2

    .line 252
    move-object/from16 v35, v2

    .line 253
    .line 254
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mPreparingChangeNotificationLatencyMillis:I

    .line 255
    .line 256
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 257
    .line 258
    .line 259
    move-result-object v2

    .line 260
    move-object/from16 v36, v2

    .line 261
    .line 262
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mSchemaMigrationCallType:I

    .line 263
    .line 264
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 265
    .line 266
    .line 267
    move-result-object v2

    .line 268
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mSkippedIcingInteraction:Z

    .line 269
    .line 270
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 271
    .line 272
    .line 273
    move-result-object v37

    .line 274
    move-object/from16 v38, v36

    .line 275
    .line 276
    move-object/from16 v36, v2

    .line 277
    .line 278
    move-object/from16 v2, v16

    .line 279
    .line 280
    move-object/from16 v16, v17

    .line 281
    .line 282
    move-object/from16 v17, v18

    .line 283
    .line 284
    move-object/from16 v18, v19

    .line 285
    .line 286
    move-object/from16 v19, v21

    .line 287
    .line 288
    move-object/from16 v21, v22

    .line 289
    .line 290
    move-object/from16 v22, v23

    .line 291
    .line 292
    move-object/from16 v23, v24

    .line 293
    .line 294
    move-object/from16 v24, v25

    .line 295
    .line 296
    move-object/from16 v25, v26

    .line 297
    .line 298
    move-object/from16 v26, v27

    .line 299
    .line 300
    move-object/from16 v27, v28

    .line 301
    .line 302
    move-object/from16 v28, v29

    .line 303
    .line 304
    move-object/from16 v29, v30

    .line 305
    .line 306
    move-object/from16 v30, v31

    .line 307
    .line 308
    move-object/from16 v31, v32

    .line 309
    .line 310
    move-object/from16 v32, v33

    .line 311
    .line 312
    move-object/from16 v33, v34

    .line 313
    .line 314
    move-object/from16 v34, v35

    .line 315
    .line 316
    move-object/from16 v35, v38

    .line 317
    .line 318
    filled-new-array/range {v2 .. v37}, [Ljava/lang/Object;

    .line 319
    .line 320
    .line 321
    move-result-object v0

    .line 322
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object v0

    .line 326
    return-object v0
.end method
