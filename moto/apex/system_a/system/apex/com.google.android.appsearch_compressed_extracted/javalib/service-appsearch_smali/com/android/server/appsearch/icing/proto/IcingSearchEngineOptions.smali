.class public final Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final ALLOW_CIRCULAR_SCHEMA_DEFINITIONS_FIELD_NUMBER:I = 0x8

.field public static final BASE_DIR_FIELD_NUMBER:I = 0x1

.field public static final BLOB_STORE_COMPRESSION_LEVEL_FIELD_NUMBER:I = 0x17

.field public static final BLOB_STORE_COMPRESSION_MEM_LEVEL_FIELD_NUMBER:I = 0x26

.field public static final BUILD_PROPERTY_EXISTENCE_METADATA_HITS_FIELD_NUMBER:I = 0xf

.field public static final CALCULATE_TIME_SINCE_LAST_ATTEMPTED_OPTIMIZE_FIELD_NUMBER:I = 0x1c

.field public static final COMPRESSION_LEVEL_FIELD_NUMBER:I = 0x7

.field public static final COMPRESSION_MEM_LEVEL_FIELD_NUMBER:I = 0x25

.field public static final COMPRESSION_THRESHOLD_BYTES_FIELD_NUMBER:I = 0x24

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

.field public static final DOCUMENT_STORE_NAMESPACE_ID_FINGERPRINT_FIELD_NUMBER:I = 0x5

.field public static final EMBEDDING_INDEX_NUM_SHARDS_FIELD_NUMBER:I = 0x2e

.field public static final ENABLE_BACKGROUND_TASK_SCHEDULER_FIELD_NUMBER:I = 0x33

.field public static final ENABLE_BLOB_STORE_FIELD_NUMBER:I = 0x10

.field public static final ENABLE_DELETE_PROPAGATION_FROM_FIELD_NUMBER:I = 0x1e

.field public static final ENABLE_EIGEN_EMBEDDING_SCORING_FIELD_NUMBER:I = 0x28

.field public static final ENABLE_EMBEDDING_BACKUP_GENERATION_FIELD_NUMBER:I = 0x1b

.field public static final ENABLE_EMBEDDING_INDEX_FIELD_NUMBER:I = 0x13

.field public static final ENABLE_EMBEDDING_ITERATOR_V2_FIELD_NUMBER:I = 0x2b

.field public static final ENABLE_EMBEDDING_QUANTIZATION_FIELD_NUMBER:I = 0x16

.field public static final ENABLE_EMBED_QUERY_OPTIMIZATION_FIELD_NUMBER:I = 0x34

.field public static final ENABLE_MARKER_FILE_FOR_OPTIMIZE_FIELD_NUMBER:I = 0x20

.field public static final ENABLE_NON_EXISTENT_QUALIFIED_ID_JOIN_FIELD_NUMBER:I = 0x31

.field public static final ENABLE_OPTIMIZE_IMPROVEMENTS_FIELD_NUMBER:I = 0x2f

.field public static final ENABLE_PASSING_FILTER_TO_CHILDREN_FIELD_NUMBER:I = 0x29

.field public static final ENABLE_PROTO_LOG_NEW_HEADER_FORMAT_FIELD_NUMBER:I = 0x2a

.field public static final ENABLE_QUALIFIED_ID_JOIN_INDEX_V3_FIELD_NUMBER:I = 0x1d

.field public static final ENABLE_REPEATED_FIELD_JOINS_FIELD_NUMBER:I = 0x18

.field public static final ENABLE_REUSABLE_DECOMPRESSION_BUFFER_FIELD_NUMBER:I = 0x2c

.field public static final ENABLE_SCHEMA_DATABASE_FIELD_NUMBER:I = 0x12

.field public static final ENABLE_SCHEMA_TYPE_ID_OPTIMIZATION_FIELD_NUMBER:I = 0x2d

.field public static final ENABLE_SCORABLE_PROPERTIES_FIELD_NUMBER:I = 0x15

.field public static final ENABLE_SKIP_SET_SCHEMA_TYPE_EQUALITY_CHECK_FIELD_NUMBER:I = 0x32

.field public static final ENABLE_SMALLER_DECOMPRESSION_BUFFER_SIZE_FIELD_NUMBER:I = 0x27

.field public static final ENABLE_SOFT_INDEX_RESTORATION_FIELD_NUMBER:I = 0x1f

.field public static final ENABLE_STRICT_PAGE_BYTE_SIZE_LIMIT_FIELD_NUMBER:I = 0x23

.field public static final EXPIRED_DOCUMENT_PURGE_THRESHOLD_MS_FIELD_NUMBER:I = 0x30

.field public static final ICU_DATA_FILE_ABSOLUTE_PATH_FIELD_NUMBER:I = 0x1a

.field public static final INDEX_MERGE_SIZE_FIELD_NUMBER:I = 0x4

.field public static final INTEGER_INDEX_BUCKET_SPLIT_THRESHOLD_FIELD_NUMBER:I = 0xb

.field public static final LITE_INDEX_SORT_AT_INDEXING_FIELD_NUMBER:I = 0xc

.field public static final LITE_INDEX_SORT_SIZE_FIELD_NUMBER:I = 0xd

.field public static final MANAGE_BLOB_FILES_FIELD_NUMBER:I = 0x21

.field public static final MAX_TOKEN_LENGTH_FIELD_NUMBER:I = 0x3

.field public static final OPTIMIZE_REBUILD_INDEX_THRESHOLD_FIELD_NUMBER:I = 0x6

.field public static final ORPHAN_BLOB_TIME_TO_LIVE_MS_FIELD_NUMBER:I = 0x11

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PRE_MAPPING_FBV_FIELD_NUMBER:I = 0x9

.field public static final RELEASE_BACKUP_SCHEMA_FILE_IF_OVERLAY_PRESENT_FIELD_NUMBER:I = 0x22

.field public static final USE_NEW_QUALIFIED_ID_JOIN_INDEX_FIELD_NUMBER:I = 0xe

.field public static final USE_PERSISTENT_HASH_MAP_FIELD_NUMBER:I = 0xa


# instance fields
.field private allowCircularSchemaDefinitions_:Z

.field private baseDir_:Ljava/lang/String;

.field private bitField0_:I

.field private bitField1_:I

.field private blobStoreCompressionLevel_:I

.field private blobStoreCompressionMemLevel_:I

.field private buildPropertyExistenceMetadataHits_:Z

.field private calculateTimeSinceLastAttemptedOptimize_:Z

.field private compressionLevel_:I

.field private compressionMemLevel_:I

.field private compressionThresholdBytes_:I

.field private documentStoreNamespaceIdFingerprint_:Z

.field private embeddingIndexNumShards_:I

.field private enableBackgroundTaskScheduler_:Z

.field private enableBlobStore_:Z

.field private enableDeletePropagationFrom_:Z

.field private enableEigenEmbeddingScoring_:Z

.field private enableEmbedQueryOptimization_:Z

.field private enableEmbeddingBackupGeneration_:Z

.field private enableEmbeddingIndex_:Z

.field private enableEmbeddingIteratorV2_:Z

.field private enableEmbeddingQuantization_:Z

.field private enableMarkerFileForOptimize_:Z

.field private enableNonExistentQualifiedIdJoin_:Z

.field private enableOptimizeImprovements_:Z

.field private enablePassingFilterToChildren_:Z

.field private enableProtoLogNewHeaderFormat_:Z

.field private enableQualifiedIdJoinIndexV3_:Z

.field private enableRepeatedFieldJoins_:Z

.field private enableReusableDecompressionBuffer_:Z

.field private enableSchemaDatabase_:Z

.field private enableSchemaTypeIdOptimization_:Z

.field private enableScorableProperties_:Z

.field private enableSkipSetSchemaTypeEqualityCheck_:Z

.field private enableSmallerDecompressionBufferSize_:Z

.field private enableSoftIndexRestoration_:Z

.field private enableStrictPageByteSizeLimit_:Z

.field private expiredDocumentPurgeThresholdMs_:J

.field private icuDataFileAbsolutePath_:Ljava/lang/String;

.field private indexMergeSize_:I

.field private integerIndexBucketSplitThreshold_:I

.field private liteIndexSortAtIndexing_:Z

.field private liteIndexSortSize_:I

.field private manageBlobFiles_:Z

.field private maxTokenLength_:I

.field private optimizeRebuildIndexThreshold_:F

.field private orphanBlobTimeToLiveMs_:J

.field private preMappingFbv_:Z

.field private releaseBackupSchemaFileIfOverlayPresent_:Z

.field private useNewQualifiedIdJoinIndex_:Z

.field private usePersistentHashMap_:Z


# direct methods
.method public static bridge synthetic -$$Nest$msetAllowCircularSchemaDefinitions(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setAllowCircularSchemaDefinitions(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetBaseDir(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setBaseDir(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetBuildPropertyExistenceMetadataHits(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setBuildPropertyExistenceMetadataHits(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetCalculateTimeSinceLastAttemptedOptimize(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setCalculateTimeSinceLastAttemptedOptimize(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetCompressionLevel(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setCompressionLevel(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetCompressionMemLevel(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setCompressionMemLevel(I)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetCompressionThresholdBytes(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setCompressionThresholdBytes(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetDocumentStoreNamespaceIdFingerprint(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setDocumentStoreNamespaceIdFingerprint(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEmbeddingIndexNumShards(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEmbeddingIndexNumShards(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableBlobStore(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableBlobStore(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableDeletePropagationFrom(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableDeletePropagationFrom(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableEigenEmbeddingScoring(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableEigenEmbeddingScoring(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableEmbedQueryOptimization(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableEmbedQueryOptimization(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableEmbeddingIndex(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableEmbeddingIndex(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableEmbeddingIteratorV2(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableEmbeddingIteratorV2(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableEmbeddingQuantization(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableEmbeddingQuantization(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableMarkerFileForOptimize(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableMarkerFileForOptimize(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableNonExistentQualifiedIdJoin(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableNonExistentQualifiedIdJoin(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableOptimizeImprovements(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableOptimizeImprovements(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnablePassingFilterToChildren(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnablePassingFilterToChildren(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableProtoLogNewHeaderFormat(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableProtoLogNewHeaderFormat(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableQualifiedIdJoinIndexV3(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableQualifiedIdJoinIndexV3(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableRepeatedFieldJoins(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableRepeatedFieldJoins(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableReusableDecompressionBuffer(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableReusableDecompressionBuffer(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableSchemaDatabase(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableSchemaDatabase(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableSchemaTypeIdOptimization(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableSchemaTypeIdOptimization(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableScorableProperties(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableScorableProperties(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableSkipSetSchemaTypeEqualityCheck(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableSkipSetSchemaTypeEqualityCheck(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableSmallerDecompressionBufferSize(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableSmallerDecompressionBufferSize(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableSoftIndexRestoration(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableSoftIndexRestoration(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetEnableStrictPageByteSizeLimit(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setEnableStrictPageByteSizeLimit(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetIcuDataFileAbsolutePath(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const-string v0, ""

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setIcuDataFileAbsolutePath(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetIndexMergeSize(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setIndexMergeSize(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetIntegerIndexBucketSplitThreshold(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setIntegerIndexBucketSplitThreshold(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetLiteIndexSortAtIndexing(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setLiteIndexSortAtIndexing(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetLiteIndexSortSize(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setLiteIndexSortSize(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetManageBlobFiles(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setManageBlobFiles(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetMaxTokenLength(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setMaxTokenLength(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetOptimizeRebuildIndexThreshold(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;F)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setOptimizeRebuildIndexThreshold(F)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetOrphanBlobTimeToLiveMs(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;J)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setOrphanBlobTimeToLiveMs(J)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetPreMappingFbv(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setPreMappingFbv(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetReleaseBackupSchemaFileIfOverlayPresent(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setReleaseBackupSchemaFileIfOverlayPresent(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetUseNewQualifiedIdJoinIndex(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setUseNewQualifiedIdJoinIndex(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetUsePersistentHashMap(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->setUsePersistentHashMap(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 5

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->baseDir_:Ljava/lang/String;

    .line 7
    .line 8
    const/16 v1, 0x1e

    .line 9
    .line 10
    iput v1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->maxTokenLength_:I

    .line 11
    .line 12
    const/high16 v1, 0x100000

    .line 13
    .line 14
    iput v1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->indexMergeSize_:I

    .line 15
    .line 16
    const/4 v1, 0x3

    .line 17
    iput v1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->compressionLevel_:I

    .line 18
    .line 19
    const/16 v2, 0x8

    .line 20
    .line 21
    iput v2, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->compressionMemLevel_:I

    .line 22
    .line 23
    const/high16 v3, 0x10000

    .line 24
    .line 25
    iput v3, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->integerIndexBucketSplitThreshold_:I

    .line 26
    .line 27
    const/16 v3, 0x2000

    .line 28
    .line 29
    iput v3, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->liteIndexSortSize_:I

    .line 30
    .line 31
    const/4 v3, 0x1

    .line 32
    iput-boolean v3, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbeddingIndex_:Z

    .line 33
    .line 34
    iput v1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->blobStoreCompressionLevel_:I

    .line 35
    .line 36
    iput v2, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->blobStoreCompressionMemLevel_:I

    .line 37
    .line 38
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->icuDataFileAbsolutePath_:Ljava/lang/String;

    .line 39
    .line 40
    iput-boolean v3, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->manageBlobFiles_:Z

    .line 41
    .line 42
    iput v3, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->embeddingIndexNumShards_:I

    .line 43
    .line 44
    const-wide/32 v0, 0xea60

    .line 45
    .line 46
    .line 47
    iput-wide v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->expiredDocumentPurgeThresholdMs_:J

    .line 48
    .line 49
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setAllowCircularSchemaDefinitions(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->allowCircularSchemaDefinitions_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setBaseDir(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x1

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->baseDir_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method private setBlobStoreCompressionLevel(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x200000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->blobStoreCompressionLevel_:I

    .line 9
    .line 10
    return-void
.end method

.method private setBlobStoreCompressionMemLevel(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x400000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->blobStoreCompressionMemLevel_:I

    .line 9
    .line 10
    return-void
.end method

.method private setBuildPropertyExistenceMetadataHits(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x4000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->buildPropertyExistenceMetadataHits_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setCalculateTimeSinceLastAttemptedOptimize(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x4000000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->calculateTimeSinceLastAttemptedOptimize_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setCompressionLevel(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->compressionLevel_:I

    .line 8
    .line 9
    return-void
.end method

.method private setCompressionMemLevel(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->compressionMemLevel_:I

    .line 8
    .line 9
    return-void
.end method

.method private setCompressionThresholdBytes(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->compressionThresholdBytes_:I

    .line 8
    .line 9
    return-void
.end method

.method private setDocumentStoreNamespaceIdFingerprint(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->documentStoreNamespaceIdFingerprint_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEmbeddingIndexNumShards(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x400

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->embeddingIndexNumShards_:I

    .line 8
    .line 9
    return-void
.end method

.method private setEnableBackgroundTaskScheduler(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    const v1, 0x8000

    .line 4
    .line 5
    .line 6
    or-int/2addr v0, v1

    .line 7
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 8
    .line 9
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableBackgroundTaskScheduler_:Z

    .line 10
    .line 11
    return-void
.end method

.method private setEnableBlobStore(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const v1, 0x8000

    .line 4
    .line 5
    .line 6
    or-int/2addr v0, v1

    .line 7
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 8
    .line 9
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableBlobStore_:Z

    .line 10
    .line 11
    return-void
.end method

.method private setEnableDeletePropagationFrom(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x10000000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableDeletePropagationFrom_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableEigenEmbeddingScoring(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEigenEmbeddingScoring_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEnableEmbedQueryOptimization(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    const/high16 v1, 0x10000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbedQueryOptimization_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableEmbeddingBackupGeneration(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x2000000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbeddingBackupGeneration_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableEmbeddingIndex(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x40000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbeddingIndex_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableEmbeddingIteratorV2(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x80

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbeddingIteratorV2_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEnableEmbeddingQuantization(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x100000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbeddingQuantization_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableMarkerFileForOptimize(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x40000000    # 2.0f

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableMarkerFileForOptimize_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableNonExistentQualifiedIdJoin(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x2000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableNonExistentQualifiedIdJoin_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEnableOptimizeImprovements(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x800

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableOptimizeImprovements_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEnablePassingFilterToChildren(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x20

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enablePassingFilterToChildren_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEnableProtoLogNewHeaderFormat(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x40

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableProtoLogNewHeaderFormat_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEnableQualifiedIdJoinIndexV3(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x8000000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableQualifiedIdJoinIndexV3_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableRepeatedFieldJoins(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x800000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableRepeatedFieldJoins_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableReusableDecompressionBuffer(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableReusableDecompressionBuffer_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEnableSchemaDatabase(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x20000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableSchemaDatabase_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableSchemaTypeIdOptimization(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x200

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableSchemaTypeIdOptimization_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEnableScorableProperties(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x80000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableScorableProperties_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableSkipSetSchemaTypeEqualityCheck(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x4000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableSkipSetSchemaTypeEqualityCheck_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEnableSmallerDecompressionBufferSize(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x8

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableSmallerDecompressionBufferSize_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setEnableSoftIndexRestoration(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x20000000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableSoftIndexRestoration_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setEnableStrictPageByteSizeLimit(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableStrictPageByteSizeLimit_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setExpiredDocumentPurgeThresholdMs(J)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x1000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->expiredDocumentPurgeThresholdMs_:J

    .line 8
    .line 9
    return-void
.end method

.method private setIcuDataFileAbsolutePath(Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 5
    .line 6
    const/high16 v1, 0x1000000

    .line 7
    .line 8
    or-int/2addr v0, v1

    .line 9
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 10
    .line 11
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->icuDataFileAbsolutePath_:Ljava/lang/String;

    .line 12
    .line 13
    return-void
.end method

.method private setIndexMergeSize(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->indexMergeSize_:I

    .line 8
    .line 9
    return-void
.end method

.method private setIntegerIndexBucketSplitThreshold(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x400

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->integerIndexBucketSplitThreshold_:I

    .line 8
    .line 9
    return-void
.end method

.method private setLiteIndexSortAtIndexing(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x800

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->liteIndexSortAtIndexing_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setLiteIndexSortSize(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x1000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->liteIndexSortSize_:I

    .line 8
    .line 9
    return-void
.end method

.method private setManageBlobFiles(Z)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, -0x80000000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->manageBlobFiles_:Z

    .line 9
    .line 10
    return-void
.end method

.method private setMaxTokenLength(I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->maxTokenLength_:I

    .line 8
    .line 9
    return-void
.end method

.method private setOptimizeRebuildIndexThreshold(F)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->optimizeRebuildIndexThreshold_:F

    .line 8
    .line 9
    return-void
.end method

.method private setOrphanBlobTimeToLiveMs(J)V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v1, 0x10000

    .line 4
    .line 5
    or-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 7
    .line 8
    iput-wide p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->orphanBlobTimeToLiveMs_:J

    .line 9
    .line 10
    return-void
.end method

.method private setPreMappingFbv(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x100

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->preMappingFbv_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setReleaseBackupSchemaFileIfOverlayPresent(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->releaseBackupSchemaFileIfOverlayPresent_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setUseNewQualifiedIdJoinIndex(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x2000

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->useNewQualifiedIdJoinIndex_:Z

    .line 8
    .line 9
    return-void
.end method

.method private setUsePersistentHashMap(Z)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    or-int/lit16 v0, v0, 0x200

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 6
    .line 7
    iput-boolean p1, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->usePersistentHashMap_:Z

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 55

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_b7

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    if-eq v0, v1, :cond_44

    .line 9
    .line 10
    const/4 v1, 0x3

    .line 11
    if-eq v0, v1, :cond_3e

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    if-eq v0, v1, :cond_36

    .line 15
    .line 16
    const/4 v1, 0x5

    .line 17
    if-eq v0, v1, :cond_33

    .line 18
    .line 19
    const/4 v1, 0x6

    .line 20
    if-ne v0, v1, :cond_31

    .line 21
    .line 22
    sget-object v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_30

    .line 25
    .line 26
    const-class v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2c

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v2, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 36
    .line 37
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2c

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    goto :goto_2e

    .line 45
    :cond_2c
    :goto_2c
    monitor-exit v1

    .line 46
    return-object v0

    .line 47
    :goto_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_2a

    .line 48
    throw v0

    .line 49
    :cond_30
    return-object v0

    .line 50
    :cond_31
    const/4 v0, 0x0

    .line 51
    throw v0

    .line 52
    :cond_33
    sget-object v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 53
    .line 54
    return-object v0

    .line 55
    :cond_36
    new-instance v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions$Builder;

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 58
    .line 59
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 60
    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_3e
    new-instance v0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 64
    .line 65
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;-><init>()V

    .line 66
    .line 67
    .line 68
    return-object v0

    .line 69
    :cond_44
    const-string v2, "bitField0_"

    .line 70
    .line 71
    const-string v3, "bitField1_"

    .line 72
    .line 73
    const-string v4, "baseDir_"

    .line 74
    .line 75
    const-string v5, "maxTokenLength_"

    .line 76
    .line 77
    const-string v6, "indexMergeSize_"

    .line 78
    .line 79
    const-string v7, "documentStoreNamespaceIdFingerprint_"

    .line 80
    .line 81
    const-string v8, "optimizeRebuildIndexThreshold_"

    .line 82
    .line 83
    const-string v9, "compressionLevel_"

    .line 84
    .line 85
    const-string v10, "allowCircularSchemaDefinitions_"

    .line 86
    .line 87
    const-string v11, "preMappingFbv_"

    .line 88
    .line 89
    const-string v12, "usePersistentHashMap_"

    .line 90
    .line 91
    const-string v13, "integerIndexBucketSplitThreshold_"

    .line 92
    .line 93
    const-string v14, "liteIndexSortAtIndexing_"

    .line 94
    .line 95
    const-string v15, "liteIndexSortSize_"

    .line 96
    .line 97
    const-string v16, "useNewQualifiedIdJoinIndex_"

    .line 98
    .line 99
    const-string v17, "buildPropertyExistenceMetadataHits_"

    .line 100
    .line 101
    const-string v18, "enableBlobStore_"

    .line 102
    .line 103
    const-string v19, "orphanBlobTimeToLiveMs_"

    .line 104
    .line 105
    const-string v20, "enableSchemaDatabase_"

    .line 106
    .line 107
    const-string v21, "enableEmbeddingIndex_"

    .line 108
    .line 109
    const-string v22, "enableScorableProperties_"

    .line 110
    .line 111
    const-string v23, "enableEmbeddingQuantization_"

    .line 112
    .line 113
    const-string v24, "blobStoreCompressionLevel_"

    .line 114
    .line 115
    const-string v25, "enableRepeatedFieldJoins_"

    .line 116
    .line 117
    const-string v26, "icuDataFileAbsolutePath_"

    .line 118
    .line 119
    const-string v27, "enableEmbeddingBackupGeneration_"

    .line 120
    .line 121
    const-string v28, "calculateTimeSinceLastAttemptedOptimize_"

    .line 122
    .line 123
    const-string v29, "enableQualifiedIdJoinIndexV3_"

    .line 124
    .line 125
    const-string v30, "enableDeletePropagationFrom_"

    .line 126
    .line 127
    const-string v31, "enableSoftIndexRestoration_"

    .line 128
    .line 129
    const-string v32, "enableMarkerFileForOptimize_"

    .line 130
    .line 131
    const-string v33, "manageBlobFiles_"

    .line 132
    .line 133
    const-string v34, "releaseBackupSchemaFileIfOverlayPresent_"

    .line 134
    .line 135
    const-string v35, "enableStrictPageByteSizeLimit_"

    .line 136
    .line 137
    const-string v36, "compressionThresholdBytes_"

    .line 138
    .line 139
    const-string v37, "compressionMemLevel_"

    .line 140
    .line 141
    const-string v38, "blobStoreCompressionMemLevel_"

    .line 142
    .line 143
    const-string v39, "enableSmallerDecompressionBufferSize_"

    .line 144
    .line 145
    const-string v40, "enableEigenEmbeddingScoring_"

    .line 146
    .line 147
    const-string v41, "enablePassingFilterToChildren_"

    .line 148
    .line 149
    const-string v42, "enableProtoLogNewHeaderFormat_"

    .line 150
    .line 151
    const-string v43, "enableEmbeddingIteratorV2_"

    .line 152
    .line 153
    const-string v44, "enableReusableDecompressionBuffer_"

    .line 154
    .line 155
    const-string v45, "enableSchemaTypeIdOptimization_"

    .line 156
    .line 157
    const-string v46, "embeddingIndexNumShards_"

    .line 158
    .line 159
    const-string v47, "enableOptimizeImprovements_"

    .line 160
    .line 161
    const-string v48, "expiredDocumentPurgeThresholdMs_"

    .line 162
    .line 163
    const-string v49, "enableNonExistentQualifiedIdJoin_"

    .line 164
    .line 165
    const-string v50, "enableSkipSetSchemaTypeEqualityCheck_"

    .line 166
    .line 167
    const-string v51, "enableBackgroundTaskScheduler_"

    .line 168
    .line 169
    const-string v52, "enableEmbedQueryOptimization_"

    .line 170
    .line 171
    filled-new-array/range {v2 .. v52}, [Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    const-string v1, "\u00011\u0000\u0002\u000141\u0000\u0000\u0000\u0001\u1008\u0000\u0003\u1004\u0001\u0004\u1004\u0002\u0005\u1007\u0003\u0006\u1001\u0004\u0007\u1004\u0005\u0008\u1007\u0007\t\u1007\u0008\n\u1007\t\u000b\u1004\n\u000c\u1007\u000b\r\u1004\u000c\u000e\u1007\r\u000f\u1007\u000e\u0010\u1007\u000f\u0011\u1002\u0010\u0012\u1007\u0011\u0013\u1007\u0012\u0015\u1007\u0013\u0016\u1007\u0014\u0017\u1004\u0015\u0018\u1007\u0017\u001a\u1008\u0018\u001b\u1007\u0019\u001c\u1007\u001a\u001d\u1007\u001b\u001e\u1007\u001c\u001f\u1007\u001d \u1007\u001e!\u1007\u001f\"\u1007 #\u1007!$\u100b\"%\u1004\u0006&\u1004\u0016\'\u1007#(\u1007$)\u1007%*\u1007&+\u1007\',\u1007(-\u1007).\u100b*/\u1007+0\u1002,1\u1007-2\u1007.3\u1007/4\u10070"

    .line 176
    .line 177
    sget-object v2, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 178
    .line 179
    invoke-static {v2, v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    return-object v0

    .line 184
    :cond_b7
    const/4 v0, 0x1

    .line 185
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    return-object v0
.end method

.method public getAllowCircularSchemaDefinitions()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->allowCircularSchemaDefinitions_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getBaseDir()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->baseDir_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getBlobStoreCompressionLevel()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->blobStoreCompressionLevel_:I

    .line 2
    .line 3
    return p0
.end method

.method public getBlobStoreCompressionMemLevel()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->blobStoreCompressionMemLevel_:I

    .line 2
    .line 3
    return p0
.end method

.method public getBuildPropertyExistenceMetadataHits()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->buildPropertyExistenceMetadataHits_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getCalculateTimeSinceLastAttemptedOptimize()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->calculateTimeSinceLastAttemptedOptimize_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getCompressionLevel()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->compressionLevel_:I

    .line 2
    .line 3
    return p0
.end method

.method public getCompressionMemLevel()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->compressionMemLevel_:I

    .line 2
    .line 3
    return p0
.end method

.method public getCompressionThresholdBytes()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->compressionThresholdBytes_:I

    .line 2
    .line 3
    return p0
.end method

.method public getDocumentStoreNamespaceIdFingerprint()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->documentStoreNamespaceIdFingerprint_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEmbeddingIndexNumShards()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->embeddingIndexNumShards_:I

    .line 2
    .line 3
    return p0
.end method

.method public getEnableBackgroundTaskScheduler()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableBackgroundTaskScheduler_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableBlobStore()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableBlobStore_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableDeletePropagationFrom()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableDeletePropagationFrom_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableEigenEmbeddingScoring()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEigenEmbeddingScoring_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableEmbedQueryOptimization()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbedQueryOptimization_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableEmbeddingBackupGeneration()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbeddingBackupGeneration_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableEmbeddingIndex()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbeddingIndex_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableEmbeddingIteratorV2()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbeddingIteratorV2_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableEmbeddingQuantization()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableEmbeddingQuantization_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableMarkerFileForOptimize()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableMarkerFileForOptimize_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableNonExistentQualifiedIdJoin()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableNonExistentQualifiedIdJoin_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableOptimizeImprovements()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableOptimizeImprovements_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnablePassingFilterToChildren()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enablePassingFilterToChildren_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableProtoLogNewHeaderFormat()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableProtoLogNewHeaderFormat_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableQualifiedIdJoinIndexV3()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableQualifiedIdJoinIndexV3_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableRepeatedFieldJoins()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableRepeatedFieldJoins_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableReusableDecompressionBuffer()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableReusableDecompressionBuffer_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableSchemaDatabase()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableSchemaDatabase_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableSchemaTypeIdOptimization()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableSchemaTypeIdOptimization_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableScorableProperties()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableScorableProperties_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableSkipSetSchemaTypeEqualityCheck()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableSkipSetSchemaTypeEqualityCheck_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableSmallerDecompressionBufferSize()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableSmallerDecompressionBufferSize_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableSoftIndexRestoration()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableSoftIndexRestoration_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getEnableStrictPageByteSizeLimit()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->enableStrictPageByteSizeLimit_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getExpiredDocumentPurgeThresholdMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->expiredDocumentPurgeThresholdMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getIcuDataFileAbsolutePath()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->icuDataFileAbsolutePath_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getIndexMergeSize()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->indexMergeSize_:I

    .line 2
    .line 3
    return p0
.end method

.method public getIntegerIndexBucketSplitThreshold()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->integerIndexBucketSplitThreshold_:I

    .line 2
    .line 3
    return p0
.end method

.method public getLiteIndexSortAtIndexing()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->liteIndexSortAtIndexing_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getLiteIndexSortSize()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->liteIndexSortSize_:I

    .line 2
    .line 3
    return p0
.end method

.method public getManageBlobFiles()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->manageBlobFiles_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getMaxTokenLength()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->maxTokenLength_:I

    .line 2
    .line 3
    return p0
.end method

.method public getOptimizeRebuildIndexThreshold()F
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->optimizeRebuildIndexThreshold_:F

    .line 2
    .line 3
    return p0
.end method

.method public getOrphanBlobTimeToLiveMs()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->orphanBlobTimeToLiveMs_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getPreMappingFbv()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->preMappingFbv_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getReleaseBackupSchemaFileIfOverlayPresent()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->releaseBackupSchemaFileIfOverlayPresent_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getUseNewQualifiedIdJoinIndex()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->useNewQualifiedIdJoinIndex_:Z

    .line 2
    .line 3
    return p0
.end method

.method public getUsePersistentHashMap()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->usePersistentHashMap_:Z

    .line 2
    .line 3
    return p0
.end method

.method public hasAllowCircularSchemaDefinitions()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x80

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasBaseDir()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    and-int/2addr p0, v0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return v0

    .line 8
    :cond_7
    const/4 p0, 0x0

    .line 9
    return p0
.end method

.method public hasBlobStoreCompressionLevel()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x200000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasBlobStoreCompressionMemLevel()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x400000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasBuildPropertyExistenceMetadataHits()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x4000

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasCalculateTimeSinceLastAttemptedOptimize()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x4000000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasCompressionLevel()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x20

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasCompressionMemLevel()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x40

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasCompressionThresholdBytes()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x4

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasDocumentStoreNamespaceIdFingerprint()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x8

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEmbeddingIndexNumShards()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x400

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnableBackgroundTaskScheduler()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    const v0, 0x8000

    .line 4
    .line 5
    .line 6
    and-int/2addr p0, v0

    .line 7
    if-eqz p0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_a
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public hasEnableBlobStore()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const v0, 0x8000

    .line 4
    .line 5
    .line 6
    and-int/2addr p0, v0

    .line 7
    if-eqz p0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_a
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public hasEnableDeletePropagationFrom()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x10000000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableEigenEmbeddingScoring()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x10

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnableEmbedQueryOptimization()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    const/high16 v0, 0x10000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableEmbeddingBackupGeneration()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x2000000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableEmbeddingIndex()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x40000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableEmbeddingIteratorV2()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x80

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnableEmbeddingQuantization()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x100000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableMarkerFileForOptimize()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x40000000    # 2.0f

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableNonExistentQualifiedIdJoin()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x2000

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnableOptimizeImprovements()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x800

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnablePassingFilterToChildren()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x20

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnableProtoLogNewHeaderFormat()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x40

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnableQualifiedIdJoinIndexV3()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x8000000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableRepeatedFieldJoins()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x800000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableReusableDecompressionBuffer()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x100

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnableSchemaDatabase()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x20000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableSchemaTypeIdOptimization()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x200

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnableScorableProperties()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x80000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableSkipSetSchemaTypeEqualityCheck()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x4000

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnableSmallerDecompressionBufferSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x8

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasEnableSoftIndexRestoration()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x20000000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasEnableStrictPageByteSizeLimit()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x2

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasExpiredDocumentPurgeThresholdMs()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x1000

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasIcuDataFileAbsolutePath()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x1000000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasIndexMergeSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x4

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasIntegerIndexBucketSplitThreshold()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x400

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasLiteIndexSortAtIndexing()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x800

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasLiteIndexSortSize()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x1000

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasManageBlobFiles()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, -0x80000000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasMaxTokenLength()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x2

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasOptimizeRebuildIndexThreshold()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x10

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasOrphanBlobTimeToLiveMs()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    const/high16 v0, 0x10000

    .line 4
    .line 5
    and-int/2addr p0, v0

    .line 6
    if-eqz p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    return p0

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0
.end method

.method public hasPreMappingFbv()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x100

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasReleaseBackupSchemaFileIfOverlayPresent()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField1_:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    and-int/2addr p0, v0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return v0

    .line 8
    :cond_7
    const/4 p0, 0x0

    .line 9
    return p0
.end method

.method public hasUseNewQualifiedIdJoinIndex()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x2000

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public hasUsePersistentHashMap()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->bitField0_:I

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0x200

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method
