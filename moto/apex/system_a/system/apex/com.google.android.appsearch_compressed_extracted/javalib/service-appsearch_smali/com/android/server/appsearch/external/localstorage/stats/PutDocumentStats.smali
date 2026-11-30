.class public final Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;
.super Landroid/app/appsearch/stats/BaseStats;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mDatabase:Ljava/lang/String;

.field public final mEmbeddingIndexLatencyMillis:I

.field public final mGenerateDocumentProtoLatencyMillis:I

.field public final mMetadataTermIndexLatencyMillis:I

.field public final mNativeDocumentSizeBytes:I

.field public final mNativeDocumentStoreLatencyMillis:I

.field public final mNativeIndexLatencyMillis:I

.field public final mNativeIndexMergeLatencyMillis:I

.field public final mNativeIntegerIndexLatencyMillis:I

.field public final mNativeLatencyMillis:I

.field public final mNativeLiteIndexSortLatencyMillis:I

.field public final mNativeNumTokensIndexed:I

.field public final mNativeQualifiedIdJoinIndexLatencyMillis:I

.field public final mNativeTermIndexLatencyMillis:I

.field public final mPackageName:Ljava/lang/String;

.field public final mRewriteDocumentTypesLatencyMillis:I

.field public final mStatusCode:I

.field public final mTotalLatencyMillis:I


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroid/app/appsearch/stats/BaseStats;-><init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mPackageName:Ljava/lang/String;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mPackageName:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mDatabase:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mDatabase:Ljava/lang/String;

    .line 11
    .line 12
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mStatusCode:I

    .line 13
    .line 14
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mStatusCode:I

    .line 15
    .line 16
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mTotalLatencyMillis:I

    .line 17
    .line 18
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mTotalLatencyMillis:I

    .line 19
    .line 20
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mGenerateDocumentProtoLatencyMillis:I

    .line 21
    .line 22
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mGenerateDocumentProtoLatencyMillis:I

    .line 23
    .line 24
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mRewriteDocumentTypesLatencyMillis:I

    .line 25
    .line 26
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mRewriteDocumentTypesLatencyMillis:I

    .line 27
    .line 28
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeLatencyMillis:I

    .line 29
    .line 30
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeLatencyMillis:I

    .line 31
    .line 32
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeDocumentStoreLatencyMillis:I

    .line 33
    .line 34
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeDocumentStoreLatencyMillis:I

    .line 35
    .line 36
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeIndexLatencyMillis:I

    .line 37
    .line 38
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeIndexLatencyMillis:I

    .line 39
    .line 40
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeIndexMergeLatencyMillis:I

    .line 41
    .line 42
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeIndexMergeLatencyMillis:I

    .line 43
    .line 44
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeDocumentSizeBytes:I

    .line 45
    .line 46
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeDocumentSizeBytes:I

    .line 47
    .line 48
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeNumTokensIndexed:I

    .line 49
    .line 50
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeNumTokensIndexed:I

    .line 51
    .line 52
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeTermIndexLatencyMillis:I

    .line 53
    .line 54
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeTermIndexLatencyMillis:I

    .line 55
    .line 56
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeIntegerIndexLatencyMillis:I

    .line 57
    .line 58
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeIntegerIndexLatencyMillis:I

    .line 59
    .line 60
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeQualifiedIdJoinIndexLatencyMillis:I

    .line 61
    .line 62
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeQualifiedIdJoinIndexLatencyMillis:I

    .line 63
    .line 64
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeLiteIndexSortLatencyMillis:I

    .line 65
    .line 66
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeLiteIndexSortLatencyMillis:I

    .line 67
    .line 68
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mMetadataTermIndexLatencyMillis:I

    .line 69
    .line 70
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mMetadataTermIndexLatencyMillis:I

    .line 71
    .line 72
    iget p1, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mEmbeddingIndexLatencyMillis:I

    .line 73
    .line 74
    iput p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mEmbeddingIndexLatencyMillis:I

    .line 75
    .line 76
    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "PutDocumentStats {\n  packageName=%s,\n  database=%s,\n  statusCode=%d,\n  totalLatencyMillis=%d,\n  generateDocumentProtoLatencyMillis=%d,\n  rewriteDocumentTypesLatencyMillis=%d,\n  nativeLatencyMillis=%d,\n  nativeDocumentStoreLatencyMillis=%d,\n  nativeIndexLatencyMillis=%d,\n  nativeIndexMergeLatencyMillis=%d,\n  nativeDocumentSizeBytes=%d,\n  nativeNumTokensIndexed=%d,\n  nativeTermIndexLatencyMillis=%d,\n  nativeIntegerIndexLatencyMillis=%d,\n  nativeQualifiedIdJoinIndexLatencyMillis=%d,\n  nativeLiteIndexSortLatencyMillis=%d,\n  metadataTermIndexLatencyMillis=%d,\n  embeddingIndexLatencyMillis=%d,\n"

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
    iget-object v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mPackageName:Ljava/lang/String;

    .line 27
    .line 28
    iget-object v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mDatabase:Ljava/lang/String;

    .line 29
    .line 30
    iget v4, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mStatusCode:I

    .line 31
    .line 32
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    iget v5, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mTotalLatencyMillis:I

    .line 37
    .line 38
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    iget v6, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mGenerateDocumentProtoLatencyMillis:I

    .line 43
    .line 44
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v6

    .line 48
    iget v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mRewriteDocumentTypesLatencyMillis:I

    .line 49
    .line 50
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    iget v8, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeLatencyMillis:I

    .line 55
    .line 56
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 57
    .line 58
    .line 59
    move-result-object v8

    .line 60
    iget v9, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeDocumentStoreLatencyMillis:I

    .line 61
    .line 62
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 63
    .line 64
    .line 65
    move-result-object v9

    .line 66
    iget v10, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeIndexLatencyMillis:I

    .line 67
    .line 68
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 69
    .line 70
    .line 71
    move-result-object v10

    .line 72
    iget v11, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeIndexMergeLatencyMillis:I

    .line 73
    .line 74
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 75
    .line 76
    .line 77
    move-result-object v11

    .line 78
    iget v12, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeDocumentSizeBytes:I

    .line 79
    .line 80
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 81
    .line 82
    .line 83
    move-result-object v12

    .line 84
    iget v13, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeNumTokensIndexed:I

    .line 85
    .line 86
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 87
    .line 88
    .line 89
    move-result-object v13

    .line 90
    iget v14, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeTermIndexLatencyMillis:I

    .line 91
    .line 92
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 93
    .line 94
    .line 95
    move-result-object v14

    .line 96
    iget v15, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeIntegerIndexLatencyMillis:I

    .line 97
    .line 98
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 99
    .line 100
    .line 101
    move-result-object v15

    .line 102
    move-object/from16 v16, v2

    .line 103
    .line 104
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeQualifiedIdJoinIndexLatencyMillis:I

    .line 105
    .line 106
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 107
    .line 108
    .line 109
    move-result-object v2

    .line 110
    move-object/from16 v17, v2

    .line 111
    .line 112
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeLiteIndexSortLatencyMillis:I

    .line 113
    .line 114
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    move-object/from16 v18, v2

    .line 119
    .line 120
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mMetadataTermIndexLatencyMillis:I

    .line 121
    .line 122
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 123
    .line 124
    .line 125
    move-result-object v2

    .line 126
    iget v0, v0, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mEmbeddingIndexLatencyMillis:I

    .line 127
    .line 128
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 129
    .line 130
    .line 131
    move-result-object v19

    .line 132
    move-object/from16 v20, v18

    .line 133
    .line 134
    move-object/from16 v18, v2

    .line 135
    .line 136
    move-object/from16 v2, v16

    .line 137
    .line 138
    move-object/from16 v16, v17

    .line 139
    .line 140
    move-object/from16 v17, v20

    .line 141
    .line 142
    filled-new-array/range {v2 .. v19}, [Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v0

    .line 150
    return-object v0
.end method
