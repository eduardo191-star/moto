.class public final Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;
.super Landroid/app/appsearch/stats/BaseStats;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mAclCheckLatencyMillis:I

.field public final mAdditionalPageCount:I

.field public final mAdditionalPageRetrievalLatencyMillis:I

.field public final mChildSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

.field public final mDatabase:Ljava/lang/String;

.field public final mFirstNativeCallLatencyMillis:I

.field public final mJavaToNativeJniLatencyMillis:I

.field public final mJoinType:I

.field public final mLiteIndexHitBufferByteSize:J

.field public final mLiteIndexHitBufferUnsortedByteSize:J

.field public final mNativeDocumentRetrievingLatencyMillis:I

.field public final mNativeIsFirstPage:Z

.field public final mNativeJoinLatencyMillis:I

.field public final mNativeLatencyMillis:I

.field public final mNativeLockAcquisitionLatencyMillis:I

.field public final mNativeNumJoinedResultsCurrentPage:I

.field public final mNativeNumResultsReturnedCurrentPage:I

.field public final mNativeNumResultsWithSnippets:I

.field public final mNativeRankingLatencyMillis:I

.field public final mNativeRequestedPageSize:I

.field public final mNativeToJavaJniLatencyMillis:I

.field public final mNumResultStatesEvicted:I

.field public final mNumResultsReturnedAdditionalPages:I

.field public final mPackageName:Ljava/lang/String;

.field public final mPageTokenType:I

.field public final mParentSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

.field public final mRewriteSearchResultLatencyMillis:I

.field public final mRewriteSearchSpecLatencyMillis:I

.field public final mSearchSourceLogTag:Ljava/lang/String;

.field public final mStatusCode:I

.field public final mTotalLatencyMillis:I

.field public final mVisibilityScope:I


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Landroid/app/appsearch/stats/BaseStats;-><init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mPackageName:Ljava/lang/String;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mPackageName:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mDatabase:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mDatabase:Ljava/lang/String;

    .line 11
    .line 12
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mStatusCode:I

    .line 13
    .line 14
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mStatusCode:I

    .line 15
    .line 16
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mTotalLatencyMillis:I

    .line 17
    .line 18
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mTotalLatencyMillis:I

    .line 19
    .line 20
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mRewriteSearchSpecLatencyMillis:I

    .line 21
    .line 22
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mRewriteSearchSpecLatencyMillis:I

    .line 23
    .line 24
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mRewriteSearchResultLatencyMillis:I

    .line 25
    .line 26
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mRewriteSearchResultLatencyMillis:I

    .line 27
    .line 28
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mAclCheckLatencyMillis:I

    .line 29
    .line 30
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mAclCheckLatencyMillis:I

    .line 31
    .line 32
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mVisibilityScope:I

    .line 33
    .line 34
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mVisibilityScope:I

    .line 35
    .line 36
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mSearchSourceLogTag:Ljava/lang/String;

    .line 37
    .line 38
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mSearchSourceLogTag:Ljava/lang/String;

    .line 39
    .line 40
    iget-boolean v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeIsFirstPage:Z

    .line 41
    .line 42
    iput-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeIsFirstPage:Z

    .line 43
    .line 44
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mAdditionalPageCount:I

    .line 45
    .line 46
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mAdditionalPageCount:I

    .line 47
    .line 48
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeRequestedPageSize:I

    .line 49
    .line 50
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeRequestedPageSize:I

    .line 51
    .line 52
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeNumResultsReturnedCurrentPage:I

    .line 53
    .line 54
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeNumResultsReturnedCurrentPage:I

    .line 55
    .line 56
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNumResultsReturnedAdditionalPages:I

    .line 57
    .line 58
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNumResultsReturnedAdditionalPages:I

    .line 59
    .line 60
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeLatencyMillis:I

    .line 61
    .line 62
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeLatencyMillis:I

    .line 63
    .line 64
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mFirstNativeCallLatencyMillis:I

    .line 65
    .line 66
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mFirstNativeCallLatencyMillis:I

    .line 67
    .line 68
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mAdditionalPageRetrievalLatencyMillis:I

    .line 69
    .line 70
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mAdditionalPageRetrievalLatencyMillis:I

    .line 71
    .line 72
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeRankingLatencyMillis:I

    .line 73
    .line 74
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeRankingLatencyMillis:I

    .line 75
    .line 76
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeDocumentRetrievingLatencyMillis:I

    .line 77
    .line 78
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeDocumentRetrievingLatencyMillis:I

    .line 79
    .line 80
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeNumResultsWithSnippets:I

    .line 81
    .line 82
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeNumResultsWithSnippets:I

    .line 83
    .line 84
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeLockAcquisitionLatencyMillis:I

    .line 85
    .line 86
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeLockAcquisitionLatencyMillis:I

    .line 87
    .line 88
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mJavaToNativeJniLatencyMillis:I

    .line 89
    .line 90
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mJavaToNativeJniLatencyMillis:I

    .line 91
    .line 92
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeToJavaJniLatencyMillis:I

    .line 93
    .line 94
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeToJavaJniLatencyMillis:I

    .line 95
    .line 96
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeJoinLatencyMillis:I

    .line 97
    .line 98
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeJoinLatencyMillis:I

    .line 99
    .line 100
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeNumJoinedResultsCurrentPage:I

    .line 101
    .line 102
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeNumJoinedResultsCurrentPage:I

    .line 103
    .line 104
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mJoinType:I

    .line 105
    .line 106
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mJoinType:I

    .line 107
    .line 108
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mParentSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 109
    .line 110
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mParentSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 111
    .line 112
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mChildSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 113
    .line 114
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mChildSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 115
    .line 116
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mLiteIndexHitBufferByteSize:J

    .line 117
    .line 118
    iput-wide v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mLiteIndexHitBufferByteSize:J

    .line 119
    .line 120
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mLiteIndexHitBufferUnsortedByteSize:J

    .line 121
    .line 122
    iput-wide v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mLiteIndexHitBufferUnsortedByteSize:J

    .line 123
    .line 124
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mPageTokenType:I

    .line 125
    .line 126
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mPageTokenType:I

    .line 127
    .line 128
    iget p1, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNumResultStatesEvicted:I

    .line 129
    .line 130
    iput p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNumResultStatesEvicted:I

    .line 131
    .line 132
    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 37

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 4
    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string v3, "QueryStats {\n  packageName=%s,\n  database=%s,\n  statusCode=%d,\n  totalLatencyMillis=%d,\n  rewriteSearchSpecLatencyMillis=%d,\n  rewriteSearchResultLatencyMillis=%d,\n  aclCheckLatencyMillis=%d,\n  visibilityScope=%d,\n  searchSourceLogTag=%s,\n  nativeIsFirstPage=%b,\n  additionalPageCount=%d,\n  nativeRequestedPageSize=%d,\n  nativeNumResultsReturnedCurrentPage=%d,\n  numResultsReturnedAdditionalPages=%d,\n  nativeLatencyMillis=%d,\n  firstNativeCallLatencyMillis=%d,\n  additionalPageRetrievalLatencyMillis=%d,\n  nativeRankingLatencyMillis=%d,\n  nativeDocumentRetrievingLatencyMillis=%d,\n  nativeNumResultsWithSnippets=%d,\n  nativeLockAcquisitionLatencyMillis=%d,\n  javaToNativeJniLatencyMillis=%d,\n  nativeToJavaJniLatencyMillis=%d,\n  nativeJoinLatencyMillis=%d,\n  nativeNumJoinedResultsCurrentPage=%d,\n  joinType=%d,\n  parentSearchStats=%s,\n  childSearchStats=%s,\n  liteIndexHitBufferByteSize=%d,\n  liteIndexHitBufferUnsortedByteSize=%d,\n  pageTokenType=%d,\n  numResultStatesEvicted=%d,\n"

    .line 8
    .line 9
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-super {v0}, Landroid/app/appsearch/stats/BaseStats;->toString()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string v3, "}"

    .line 20
    .line 21
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    iget-object v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mPackageName:Ljava/lang/String;

    .line 29
    .line 30
    iget-object v4, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mDatabase:Ljava/lang/String;

    .line 31
    .line 32
    iget v5, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mStatusCode:I

    .line 33
    .line 34
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    iget v6, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mTotalLatencyMillis:I

    .line 39
    .line 40
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 41
    .line 42
    .line 43
    move-result-object v6

    .line 44
    iget v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mRewriteSearchSpecLatencyMillis:I

    .line 45
    .line 46
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object v7

    .line 50
    iget v8, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mRewriteSearchResultLatencyMillis:I

    .line 51
    .line 52
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object v8

    .line 56
    iget v9, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mAclCheckLatencyMillis:I

    .line 57
    .line 58
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object v9

    .line 62
    iget v10, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mVisibilityScope:I

    .line 63
    .line 64
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 65
    .line 66
    .line 67
    move-result-object v10

    .line 68
    iget-object v11, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mSearchSourceLogTag:Ljava/lang/String;

    .line 69
    .line 70
    iget-boolean v12, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeIsFirstPage:Z

    .line 71
    .line 72
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 73
    .line 74
    .line 75
    move-result-object v12

    .line 76
    iget v13, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mAdditionalPageCount:I

    .line 77
    .line 78
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 79
    .line 80
    .line 81
    move-result-object v13

    .line 82
    iget v14, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeRequestedPageSize:I

    .line 83
    .line 84
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    .line 86
    .line 87
    move-result-object v14

    .line 88
    iget v15, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeNumResultsReturnedCurrentPage:I

    .line 89
    .line 90
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object v15

    .line 94
    move-object/from16 v16, v3

    .line 95
    .line 96
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNumResultsReturnedAdditionalPages:I

    .line 97
    .line 98
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 99
    .line 100
    .line 101
    move-result-object v3

    .line 102
    move-object/from16 v17, v3

    .line 103
    .line 104
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeLatencyMillis:I

    .line 105
    .line 106
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 107
    .line 108
    .line 109
    move-result-object v3

    .line 110
    move-object/from16 v18, v3

    .line 111
    .line 112
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mFirstNativeCallLatencyMillis:I

    .line 113
    .line 114
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 115
    .line 116
    .line 117
    move-result-object v3

    .line 118
    move-object/from16 v19, v3

    .line 119
    .line 120
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mAdditionalPageRetrievalLatencyMillis:I

    .line 121
    .line 122
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 123
    .line 124
    .line 125
    move-result-object v3

    .line 126
    move-object/from16 v20, v3

    .line 127
    .line 128
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeRankingLatencyMillis:I

    .line 129
    .line 130
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 131
    .line 132
    .line 133
    move-result-object v3

    .line 134
    move-object/from16 v21, v3

    .line 135
    .line 136
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeDocumentRetrievingLatencyMillis:I

    .line 137
    .line 138
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 139
    .line 140
    .line 141
    move-result-object v3

    .line 142
    move-object/from16 v22, v3

    .line 143
    .line 144
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeNumResultsWithSnippets:I

    .line 145
    .line 146
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 147
    .line 148
    .line 149
    move-result-object v3

    .line 150
    move-object/from16 v23, v3

    .line 151
    .line 152
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeLockAcquisitionLatencyMillis:I

    .line 153
    .line 154
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 155
    .line 156
    .line 157
    move-result-object v3

    .line 158
    move-object/from16 v24, v3

    .line 159
    .line 160
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mJavaToNativeJniLatencyMillis:I

    .line 161
    .line 162
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 163
    .line 164
    .line 165
    move-result-object v3

    .line 166
    move-object/from16 v25, v3

    .line 167
    .line 168
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeToJavaJniLatencyMillis:I

    .line 169
    .line 170
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 171
    .line 172
    .line 173
    move-result-object v3

    .line 174
    move-object/from16 v26, v3

    .line 175
    .line 176
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeJoinLatencyMillis:I

    .line 177
    .line 178
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 179
    .line 180
    .line 181
    move-result-object v3

    .line 182
    move-object/from16 v27, v3

    .line 183
    .line 184
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeNumJoinedResultsCurrentPage:I

    .line 185
    .line 186
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 187
    .line 188
    .line 189
    move-result-object v3

    .line 190
    move-object/from16 v28, v3

    .line 191
    .line 192
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mJoinType:I

    .line 193
    .line 194
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 195
    .line 196
    .line 197
    move-result-object v3

    .line 198
    move-object/from16 v29, v3

    .line 199
    .line 200
    iget-object v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mParentSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 201
    .line 202
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v3

    .line 206
    move-object/from16 v30, v4

    .line 207
    .line 208
    const-string v4, "\n"

    .line 209
    .line 210
    move-object/from16 v31, v5

    .line 211
    .line 212
    const-string v5, "\n  "

    .line 213
    .line 214
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v3

    .line 218
    move-object/from16 v32, v3

    .line 219
    .line 220
    iget-object v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mChildSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 221
    .line 222
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v3

    .line 226
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object v3

    .line 230
    iget-wide v4, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mLiteIndexHitBufferByteSize:J

    .line 231
    .line 232
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 233
    .line 234
    .line 235
    move-result-object v4

    .line 236
    move-object v5, v3

    .line 237
    move-object/from16 v33, v4

    .line 238
    .line 239
    iget-wide v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mLiteIndexHitBufferUnsortedByteSize:J

    .line 240
    .line 241
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 242
    .line 243
    .line 244
    move-result-object v3

    .line 245
    iget v4, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mPageTokenType:I

    .line 246
    .line 247
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 248
    .line 249
    .line 250
    move-result-object v4

    .line 251
    iget v0, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNumResultStatesEvicted:I

    .line 252
    .line 253
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 254
    .line 255
    .line 256
    move-result-object v34

    .line 257
    move-object/from16 v35, v32

    .line 258
    .line 259
    move-object/from16 v32, v3

    .line 260
    .line 261
    move-object/from16 v3, v16

    .line 262
    .line 263
    move-object/from16 v16, v17

    .line 264
    .line 265
    move-object/from16 v17, v18

    .line 266
    .line 267
    move-object/from16 v18, v19

    .line 268
    .line 269
    move-object/from16 v19, v20

    .line 270
    .line 271
    move-object/from16 v20, v21

    .line 272
    .line 273
    move-object/from16 v21, v22

    .line 274
    .line 275
    move-object/from16 v22, v23

    .line 276
    .line 277
    move-object/from16 v23, v24

    .line 278
    .line 279
    move-object/from16 v24, v25

    .line 280
    .line 281
    move-object/from16 v25, v26

    .line 282
    .line 283
    move-object/from16 v26, v27

    .line 284
    .line 285
    move-object/from16 v27, v28

    .line 286
    .line 287
    move-object/from16 v28, v29

    .line 288
    .line 289
    move-object/from16 v29, v35

    .line 290
    .line 291
    move-object/from16 v35, v33

    .line 292
    .line 293
    move-object/from16 v33, v4

    .line 294
    .line 295
    move-object/from16 v4, v30

    .line 296
    .line 297
    move-object/from16 v30, v5

    .line 298
    .line 299
    move-object/from16 v5, v31

    .line 300
    .line 301
    move-object/from16 v31, v35

    .line 302
    .line 303
    filled-new-array/range {v3 .. v34}, [Ljava/lang/Object;

    .line 304
    .line 305
    .line 306
    move-result-object v0

    .line 307
    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 308
    .line 309
    .line 310
    move-result-object v0

    .line 311
    return-object v0
.end method
