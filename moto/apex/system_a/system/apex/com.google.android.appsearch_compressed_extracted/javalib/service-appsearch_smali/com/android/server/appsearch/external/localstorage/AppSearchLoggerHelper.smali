.class public abstract Lcom/android/server/appsearch/external/localstorage/AppSearchLoggerHelper;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static copyNativeStats(Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;)Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;
    .registers 23

    .line 1
    invoke-static/range {p0 .. p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getQueryLength()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumTerms()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumNamespacesFiltered()I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumSchemaTypesFiltered()I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getRankingStrategy()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$RankingStrategy$Code;->getNumber()I

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumDocumentsScored()I

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getParseQueryLatencyMs()I

    .line 33
    .line 34
    .line 35
    move-result v6

    .line 36
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getScoringLatencyMs()I

    .line 37
    .line 38
    .line 39
    move-result v7

    .line 40
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getIsNumericQuery()Z

    .line 41
    .line 42
    .line 43
    move-result v8

    .line 44
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumFetchedHitsLiteIndex()I

    .line 45
    .line 46
    .line 47
    move-result v9

    .line 48
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumFetchedHitsMainIndex()I

    .line 49
    .line 50
    .line 51
    move-result v10

    .line 52
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumFetchedHitsIntegerIndex()I

    .line 53
    .line 54
    .line 55
    move-result v11

    .line 56
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getQueryProcessorLexerExtractTokenLatencyMs()I

    .line 57
    .line 58
    .line 59
    move-result v12

    .line 60
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getQueryProcessorParserConsumeQueryLatencyMs()I

    .line 61
    .line 62
    .line 63
    move-result v13

    .line 64
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getQueryProcessorQueryVisitorLatencyMs()I

    .line 65
    .line 66
    .line 67
    move-result v14

    .line 68
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumUnquantizedEmbeddingsScored()I

    .line 69
    .line 70
    .line 71
    move-result v15

    .line 72
    move/from16 v16, v15

    .line 73
    .line 74
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumQuantizedEmbeddingsScored()I

    .line 75
    .line 76
    .line 77
    move-result v15

    .line 78
    move/from16 v17, v15

    .line 79
    .line 80
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumEmbeddingShardsRead()I

    .line 81
    .line 82
    .line 83
    move-result v15

    .line 84
    move/from16 v18, v14

    .line 85
    .line 86
    move/from16 v19, v15

    .line 87
    .line 88
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;->getNumEmbeddingBytesRead()J

    .line 89
    .line 90
    .line 91
    move-result-wide v14

    .line 92
    move-wide/from16 v20, v14

    .line 93
    .line 94
    new-instance v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 95
    .line 96
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 97
    .line 98
    .line 99
    iput v0, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryLength:I

    .line 100
    .line 101
    iput v1, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumTerms:I

    .line 102
    .line 103
    iput v2, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumNamespacesFiltered:I

    .line 104
    .line 105
    iput v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumSchemaTypesFiltered:I

    .line 106
    .line 107
    iput v4, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeRankingStrategy:I

    .line 108
    .line 109
    iput v5, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumDocumentsScored:I

    .line 110
    .line 111
    iput v6, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeParseQueryLatencyMillis:I

    .line 112
    .line 113
    iput v7, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeScoringLatencyMillis:I

    .line 114
    .line 115
    iput-boolean v8, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeIsNumericQuery:Z

    .line 116
    .line 117
    iput v9, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsLiteIndex:I

    .line 118
    .line 119
    iput v10, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsMainIndex:I

    .line 120
    .line 121
    iput v11, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsIntegerIndex:I

    .line 122
    .line 123
    iput v12, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorLexerExtractTokenLatencyMillis:I

    .line 124
    .line 125
    iput v13, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorParserConsumeQueryLatencyMillis:I

    .line 126
    .line 127
    move/from16 v0, v18

    .line 128
    .line 129
    iput v0, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorQueryVisitorLatencyMillis:I

    .line 130
    .line 131
    move/from16 v0, v16

    .line 132
    .line 133
    iput v0, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumUnquantizedEmbeddingsScored:I

    .line 134
    .line 135
    move/from16 v0, v17

    .line 136
    .line 137
    iput v0, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumQuantizedEmbeddingsScored:I

    .line 138
    .line 139
    move/from16 v0, v19

    .line 140
    .line 141
    iput v0, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumEmbeddingShardsRead:I

    .line 142
    .line 143
    move-wide/from16 v0, v20

    .line 144
    .line 145
    iput-wide v0, v14, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumEmbeddingBytesRead:J

    .line 146
    .line 147
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 148
    .line 149
    .line 150
    return-object v14
.end method

.method public static copyNativeStats(Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)V
    .registers 3

    .line 151
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getLatencyMs()I

    move-result v0

    .line 153
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeLatencyMillis:I

    .line 154
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getDocumentStoreRecoveryCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    move-result v0

    .line 155
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeDocumentStoreRecoveryCause:I

    .line 156
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    move-result v0

    .line 157
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeIndexRestorationCause:I

    .line 158
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getSchemaStoreRecoveryCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    move-result v0

    .line 159
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeSchemaStoreRecoveryCause:I

    .line 160
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getDocumentStoreRecoveryLatencyMs()I

    move-result v0

    .line 161
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeDocumentStoreRecoveryLatencyMillis:I

    .line 162
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getIndexRestorationLatencyMs()I

    move-result v0

    .line 163
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeIndexRestorationLatencyMillis:I

    .line 164
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getSchemaStoreRecoveryLatencyMs()I

    move-result v0

    .line 165
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeSchemaStoreRecoveryLatencyMillis:I

    .line 166
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getDocumentStoreDataStatus()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;->getNumber()I

    move-result v0

    .line 167
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeDocumentStoreDataStatus:I

    .line 168
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getNumDocuments()I

    move-result v0

    .line 169
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeNumDocuments:I

    .line 170
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getNumSchemaTypes()I

    move-result v0

    .line 171
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeNumSchemaTypes:I

    .line 172
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getNumPreviousInitFailures()I

    move-result v0

    .line 173
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeNumPreviousInitFailures:I

    .line 174
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getIntegerIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    move-result v0

    .line 175
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeIntegerIndexRestorationCause:I

    .line 176
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getQualifiedIdJoinIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    move-result v0

    .line 177
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeQualifiedIdJoinIndexRestorationCause:I

    .line 178
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getEmbeddingIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->getNumber()I

    move-result v0

    .line 179
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeEmbeddingIndexRestorationCause:I

    .line 180
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getInitializeIcuDataStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v0

    .line 181
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeInitializeIcuDataStatusCode:I

    .line 182
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getNumFailedReindexedDocuments()I

    move-result p0

    .line 183
    iput p0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeNumFailedReindexedDocuments:I

    return-void
.end method

.method public static copyNativeStats(Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;)V
    .registers 4

    .line 247
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getLatencyMs()I

    move-result v0

    .line 249
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeLatencyMillis:I

    .line 250
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getDocumentStoreOptimizeLatencyMs()I

    move-result v0

    .line 251
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeDocumentStoreOptimizeLatencyMillis:I

    .line 252
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getIndexRestorationLatencyMs()I

    move-result v0

    .line 253
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeIndexRestorationLatencyMillis:I

    .line 254
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getNumOriginalDocuments()I

    move-result v0

    .line 255
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeOriginalDocumentCount:I

    .line 256
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getNumDeletedDocuments()I

    move-result v0

    .line 257
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeDeletedDocumentCount:I

    .line 258
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getNumExpiredDocuments()I

    move-result v0

    .line 259
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeExpiredDocumentCount:I

    .line 260
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getStorageSizeBefore()J

    move-result-wide v0

    .line 261
    iput-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeStorageSizeBeforeBytes:J

    .line 262
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getStorageSizeAfter()J

    move-result-wide v0

    .line 263
    iput-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeStorageSizeAfterBytes:J

    .line 264
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getTimeSinceLastOptimizeMs()J

    move-result-wide v0

    .line 265
    iput-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeTimeSinceLastOptimizeMillis:J

    .line 266
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getIndexRestorationMode()Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto$IndexRestorationMode;->getNumber()I

    move-result v0

    .line 267
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mIndexRestorationMode:I

    .line 268
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getNumOriginalNamespaces()I

    move-result v0

    .line 269
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNumOriginalNamespaces:I

    .line 270
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;->getNumDeletedNamespaces()I

    move-result p0

    .line 271
    iput p0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNumDeletedNamespaces:I

    return-void
.end method

.method public static copyNativeStats(Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;)V
    .registers 3

    .line 272
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    move-result-object v0

    .line 274
    iput-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mPersistType:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 275
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getLatencyMs()I

    move-result v0

    .line 276
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mNativeLatencyMillis:I

    .line 277
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getBlobStorePersistLatencyMs()I

    move-result v0

    .line 278
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mBlobStorePersistLatencyMillis:I

    .line 279
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getDocumentStoreTotalPersistLatencyMs()I

    move-result v0

    .line 280
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mDocumentStoreTotalPersistLatencyMillis:I

    .line 281
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getDocumentStoreComponentsPersistLatencyMs()I

    move-result v0

    .line 282
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mDocumentStoreComponentsPersistLatencyMillis:I

    .line 283
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getDocumentStoreChecksumUpdateLatencyMs()I

    move-result v0

    .line 284
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mDocumentStoreChecksumUpdateLatencyMillis:I

    .line 285
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getDocumentLogChecksumUpdateLatencyMs()I

    move-result v0

    .line 286
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mDocumentLogChecksumUpdateLatencyMillis:I

    .line 287
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getDocumentLogDataSyncLatencyMs()I

    move-result v0

    .line 288
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mDocumentLogDataSyncLatencyMillis:I

    .line 289
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getSchemaStorePersistLatencyMs()I

    move-result v0

    .line 290
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mSchemaStorePersistLatencyMillis:I

    .line 291
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getIndexPersistLatencyMs()I

    move-result v0

    .line 292
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mIndexPersistLatencyMillis:I

    .line 293
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getIntegerIndexPersistLatencyMs()I

    move-result v0

    .line 294
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mIntegerIndexPersistLatencyMillis:I

    .line 295
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getQualifiedIdJoinIndexPersistLatencyMs()I

    move-result v0

    .line 296
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mQualifiedIdJoinIndexPersistLatencyMillis:I

    .line 297
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;->getEmbeddingIndexPersistLatencyMs()I

    move-result p0

    .line 298
    iput p0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mEmbeddingIndexPersistLatencyMillis:I

    return-void
.end method

.method public static copyNativeStats(Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;)V
    .registers 3

    .line 222
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getLatencyMs()I

    move-result v0

    .line 224
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeLatencyMillis:I

    .line 225
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getDocumentStoreLatencyMs()I

    move-result v0

    .line 226
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeDocumentStoreLatencyMillis:I

    .line 227
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getIndexLatencyMs()I

    move-result v0

    .line 228
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeIndexLatencyMillis:I

    .line 229
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getIndexMergeLatencyMs()I

    move-result v0

    .line 230
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeIndexMergeLatencyMillis:I

    .line 231
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getDocumentSize()I

    move-result v0

    .line 232
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeDocumentSizeBytes:I

    .line 233
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getTokenizationStats()Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto$TokenizationStats;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto$TokenizationStats;->getNumTokensIndexed()I

    move-result v0

    .line 234
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeNumTokensIndexed:I

    .line 235
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getTermIndexLatencyMs()I

    move-result v0

    .line 236
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeTermIndexLatencyMillis:I

    .line 237
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getIntegerIndexLatencyMs()I

    move-result v0

    .line 238
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeIntegerIndexLatencyMillis:I

    .line 239
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getQualifiedIdJoinIndexLatencyMs()I

    move-result v0

    .line 240
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeQualifiedIdJoinIndexLatencyMillis:I

    .line 241
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getLiteIndexSortLatencyMs()I

    move-result v0

    .line 242
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mNativeLiteIndexSortLatencyMillis:I

    .line 243
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getMetadataTermIndexLatencyMs()I

    move-result v0

    .line 244
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mMetadataTermIndexLatencyMillis:I

    .line 245
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;->getEmbeddingIndexLatencyMs()I

    move-result p0

    .line 246
    iput p0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mEmbeddingIndexLatencyMillis:I

    return-void
.end method

.method public static copyNativeStats(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;)V
    .registers 4

    .line 184
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getIsFirstPage()Z

    move-result v0

    .line 187
    iput-boolean v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeIsFirstPage:Z

    .line 188
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getRequestedPageSize()I

    move-result v0

    .line 189
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeRequestedPageSize:I

    .line 190
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNumResultsReturnedCurrentPage()I

    move-result v0

    .line 191
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeNumResultsReturnedCurrentPage:I

    .line 192
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getLatencyMs()I

    move-result v0

    .line 193
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeLatencyMillis:I

    .line 194
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getRankingLatencyMs()I

    move-result v0

    .line 195
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeRankingLatencyMillis:I

    .line 196
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getDocumentRetrievalLatencyMs()I

    move-result v0

    .line 197
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeDocumentRetrievingLatencyMillis:I

    .line 198
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNumResultsWithSnippets()I

    move-result v0

    .line 199
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeNumResultsWithSnippets:I

    .line 200
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getLockAcquisitionLatencyMs()I

    move-result v0

    .line 201
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeLockAcquisitionLatencyMillis:I

    .line 202
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getJavaToNativeJniLatencyMs()I

    move-result v0

    .line 203
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mJavaToNativeJniLatencyMillis:I

    .line 204
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNativeToJavaJniLatencyMs()I

    move-result v0

    .line 205
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeToJavaJniLatencyMillis:I

    .line 206
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getJoinLatencyMs()I

    move-result v0

    .line 207
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeJoinLatencyMillis:I

    .line 208
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNumJoinedResultsReturnedCurrentPage()I

    move-result v0

    .line 209
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNativeNumJoinedResultsCurrentPage:I

    .line 210
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getParentSearchStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchLoggerHelper;->copyNativeStats(Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;)Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    move-result-object v0

    .line 211
    iput-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mParentSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 212
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getChildSearchStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchLoggerHelper;->copyNativeStats(Lcom/android/server/appsearch/icing/proto/QueryStatsProto$SearchStats;)Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    move-result-object v0

    .line 213
    iput-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mChildSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 214
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getLiteIndexHitBufferByteSize()J

    move-result-wide v0

    .line 215
    iput-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mLiteIndexHitBufferByteSize:J

    .line 216
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getLiteIndexHitBufferUnsortedByteSize()J

    move-result-wide v0

    .line 217
    iput-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mLiteIndexHitBufferUnsortedByteSize:J

    .line 218
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getPageTokenType()Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;->getNumber()I

    move-result v0

    .line 219
    iput v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mPageTokenType:I

    .line 220
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNumResultStatesEvicted()I

    move-result p0

    .line 221
    iput p0, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNumResultStatesEvicted:I

    return-void
.end method
