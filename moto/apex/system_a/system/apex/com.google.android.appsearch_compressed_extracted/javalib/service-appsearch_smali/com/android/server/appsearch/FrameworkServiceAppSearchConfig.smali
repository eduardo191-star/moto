.class public final Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/ServiceAppSearchConfig;


# static fields
.field public static final KEYS_TO_ALL_CACHED_VALUES:[Ljava/lang/String;

.field public static volatile sConfig:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;


# instance fields
.field public mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerConfig;

.field public mBundleLocked:Landroid/os/Bundle;

.field public mDenylistLocked:Lcom/android/server/appsearch/Denylist;

.field public mIsClosedLocked:Z

.field public mLock:Ljava/lang/Object;

.field public mOnDeviceConfigChangedListener:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda1;

.field public mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;


# direct methods
.method static constructor <clinit>()V
    .registers 53

    .line 1
    const-string v51, "max_doc_count_optimize_threshold"

    .line 2
    .line 3
    const-string v52, "embedding_index_num_shards"

    .line 4
    .line 5
    const-string v1, "min_time_interval_between_samples_millis"

    .line 6
    .line 7
    const-string v2, "sampling_interval_default"

    .line 8
    .line 9
    const-string v3, "sampling_interval_for_batch_call_stats"

    .line 10
    .line 11
    const-string v4, "sampling_interval_for_put_document_stats"

    .line 12
    .line 13
    const-string v5, "sampling_interval_for_initialize_stats"

    .line 14
    .line 15
    const-string v6, "sampling_interval_for_search_stats"

    .line 16
    .line 17
    const-string v7, "sampling_interval_for_global_search_stats"

    .line 18
    .line 19
    const-string v8, "sampling_interval_for_optimize_stats"

    .line 20
    .line 21
    const-string v9, "limit_config_max_document_size_bytes"

    .line 22
    .line 23
    const-string v10, "limit_config_max_byte_limit_batch_put"

    .line 24
    .line 25
    const-string v11, "limit_config_per_package_document_count_limit"

    .line 26
    .line 27
    const-string v12, "limit_config_document_count_limit_start_threshold"

    .line 28
    .line 29
    const-string v13, "limit_config_max_suggestion_count"

    .line 30
    .line 31
    const-string v14, "bytes_optimize_threshold"

    .line 32
    .line 33
    const-string v15, "time_optimize_threshold"

    .line 34
    .line 35
    const-string v16, "doc_count_optimize_threshold"

    .line 36
    .line 37
    const-string v17, "min_time_optimize_threshold"

    .line 38
    .line 39
    const-string v18, "api_call_stats_limit"

    .line 40
    .line 41
    const-string v19, "denylist"

    .line 42
    .line 43
    const-string v20, "rate_limit_enabled"

    .line 44
    .line 45
    const-string v21, "rate_limit_task_queue_total_capacity"

    .line 46
    .line 47
    const-string v22, "rate_limit_task_queue_per_package_capacity_percentage"

    .line 48
    .line 49
    const-string v23, "rate_limit_api_costs"

    .line 50
    .line 51
    const-string v24, "icing_max_token_length"

    .line 52
    .line 53
    const-string v25, "icing_index_merge_size"

    .line 54
    .line 55
    const-string v26, "icing_document_store_namespace_id_fingerprint"

    .line 56
    .line 57
    const-string v27, "icing_optimize_rebuild_index_threshold"

    .line 58
    .line 59
    const-string v28, "icing_compression_level"

    .line 60
    .line 61
    const-string v29, "icing_use_read_only_search"

    .line 62
    .line 63
    const-string v30, "icing_use_pre_mapping_with_file_backed_vector"

    .line 64
    .line 65
    const-string v31, "icing_use_persistent_hashmap"

    .line 66
    .line 67
    const-string v32, "icing_max_page_bytes_limit"

    .line 68
    .line 69
    const-string v33, "icing_integer_index_bucket_split_threshold"

    .line 70
    .line 71
    const-string v34, "icing_lite_index_sort_at_indexing"

    .line 72
    .line 73
    const-string v35, "icing_lite_index_sort_size"

    .line 74
    .line 75
    const-string v36, "should_retrieve_parent_info"

    .line 76
    .line 77
    const-string v37, "use_new_qualified_id_join_index"

    .line 78
    .line 79
    const-string v38, "build_property_existence_metadata_hits"

    .line 80
    .line 81
    const-string v39, "app_function_call_timeout_millis"

    .line 82
    .line 83
    const-string v40, "fully_persist_job_interval"

    .line 84
    .line 85
    const-string v41, "persist_delay"

    .line 86
    .line 87
    const-string v42, "max_open_blob_count"

    .line 88
    .line 89
    const-string v43, "orphan_blob_time_to_live_ms"

    .line 90
    .line 91
    const-string v44, "lightweight_persist_type"

    .line 92
    .line 93
    const-string v45, "lightweight_persist_type"

    .line 94
    .line 95
    const-string v46, "compression_threshold_bytes"

    .line 96
    .line 97
    const-string v47, "use_fixed_executor_service"

    .line 98
    .line 99
    const-string v48, "compression_mem_level"

    .line 100
    .line 101
    const-string v49, "check_optimize_delay_millis"

    .line 102
    .line 103
    const-string v50, "max_bytes_optimize_threshold"

    .line 104
    .line 105
    filled-new-array/range {v1 .. v52}, [Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    sput-object v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->KEYS_TO_ALL_CACHED_VALUES:[Ljava/lang/String;

    .line 110
    .line 111
    return-void
.end method

.method public static create(Ljava/util/concurrent/Executor;Landroid/content/Context;)Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;
    .registers 5

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    new-instance p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 5
    .line 6
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance v0, Ljava/lang/Object;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 15
    .line 16
    new-instance v0, Landroid/os/Bundle;

    .line 17
    .line 18
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 22
    .line 23
    sget-object v0, Lcom/android/server/appsearch/Denylist;->EMPTY_INSTANCE:Lcom/android/server/appsearch/Denylist;

    .line 24
    .line 25
    iput-object v0, p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mDenylistLocked:Lcom/android/server/appsearch/Denylist;

    .line 26
    .line 27
    const/high16 v0, 0x3f800000    # 1.0f

    .line 28
    .line 29
    const-string v1, ""

    .line 30
    .line 31
    const v2, 0x7fffffff

    .line 32
    .line 33
    .line 34
    invoke-static {v2, v0, v1}, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->create(IFLjava/lang/String;)Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    iput-object v0, p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 39
    .line 40
    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mIsClosedLocked:Z

    .line 42
    .line 43
    new-instance v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda1;

    .line 44
    .line 45
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 46
    .line 47
    .line 48
    iput-object p1, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 49
    .line 50
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 51
    .line 52
    .line 53
    iput-object v0, p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mOnDeviceConfigChangedListener:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda1;

    .line 54
    .line 55
    new-instance v0, Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerConfig;

    .line 56
    .line 57
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 58
    .line 59
    .line 60
    iput-object v0, p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerConfig;

    .line 61
    .line 62
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 63
    .line 64
    .line 65
    new-instance v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda0;

    .line 66
    .line 67
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 68
    .line 69
    .line 70
    iput-object p1, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 71
    .line 72
    iput-object p0, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/Executor;

    .line 73
    .line 74
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 75
    .line 76
    .line 77
    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 78
    .line 79
    .line 80
    return-object p1
.end method


# virtual methods
.method public final close()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mIsClosedLocked:Z

    .line 5
    .line 6
    if-eqz v1, :cond_b

    .line 7
    .line 8
    monitor-exit v0

    .line 9
    return-void

    .line 10
    :catchall_9
    move-exception p0

    .line 11
    goto :goto_15

    .line 12
    :cond_b
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mOnDeviceConfigChangedListener:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda1;

    .line 13
    .line 14
    invoke-static {v1}, Landroid/provider/DeviceConfig;->removeOnPropertiesChangedListener(Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 15
    .line 16
    .line 17
    const/4 v1, 0x1

    .line 18
    iput-boolean v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mIsClosedLocked:Z

    .line 19
    .line 20
    monitor-exit v0

    .line 21
    return-void

    .line 22
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_9

    .line 23
    throw p0
.end method

.method public final getAllowCircularSchemaDefinitions()Z
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 8
    .line 9
    const/16 v1, 0x22

    .line 10
    .line 11
    if-lt p0, v1, :cond_e

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    goto :goto_f

    .line 15
    :cond_e
    const/4 p0, 0x0

    .line 16
    :goto_f
    monitor-exit v0

    .line 17
    return p0

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    .line 20
    throw p0
.end method

.method public final getCachedMaxBytesOptimizeThreshold()J
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "max_bytes_optimize_threshold"

    .line 10
    .line 11
    const-wide/32 v2, 0x20000000

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    .line 15
    .line 16
    .line 17
    move-result-wide v1

    .line 18
    monitor-exit v0

    .line 19
    return-wide v1

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    .line 22
    throw p0
.end method

.method public final getCachedMaxDocCountOptimizeThreshold()J
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "max_doc_count_optimize_threshold"

    .line 10
    .line 11
    const-wide/32 v2, 0x7a120

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    .line 15
    .line 16
    .line 17
    move-result-wide v1

    .line 18
    monitor-exit v0

    .line 19
    return-wide v1

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    .line 22
    throw p0
.end method

.method public final getCachedMinTimeIntervalBetweenSamplesMillis()J
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "min_time_interval_between_samples_millis"

    .line 10
    .line 11
    const-wide/16 v2, 0x32

    .line 12
    .line 13
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    .line 14
    .line 15
    .line 16
    move-result-wide v1

    .line 17
    monitor-exit v0

    .line 18
    return-wide v1

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    .line 21
    throw p0
.end method

.method public final getCachedMinTimeOptimizeThresholdMs()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "min_time_optimize_threshold"

    .line 10
    .line 11
    const v2, 0xdbba00

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    monitor-exit v0

    .line 19
    return p0

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    .line 22
    throw p0
.end method

.method public final getCachedPersistDelayMillis()J
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "persist_delay"

    .line 10
    .line 11
    const-wide/32 v2, 0xea60

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    .line 15
    .line 16
    .line 17
    move-result-wide v1

    .line 18
    monitor-exit v0

    .line 19
    return-wide v1

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    .line 22
    throw p0
.end method

.method public final getCachedRateLimitEnabled()Z
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "rate_limit_enabled"

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    monitor-exit v0

    .line 17
    return p0

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    .line 20
    throw p0
.end method

.method public final getCachedSamplingIntervalDefault()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "sampling_interval_default"

    .line 10
    .line 11
    const/16 v2, 0xa

    .line 12
    .line 13
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    monitor-exit v0

    .line 18
    return p0

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    .line 21
    throw p0
.end method

.method public final getCachedSamplingIntervalForBatchCallStats()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v2, "sampling_interval_for_batch_call_stats"

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalDefault()I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    monitor-exit v0

    .line 20
    return p0

    .line 21
    :catchall_14
    move-exception p0

    .line 22
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    .line 23
    throw p0
.end method

.method public final getCachedSamplingIntervalForInitializeStats()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v2, "sampling_interval_for_initialize_stats"

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalDefault()I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    monitor-exit v0

    .line 20
    return p0

    .line 21
    :catchall_14
    move-exception p0

    .line 22
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    .line 23
    throw p0
.end method

.method public final getCachedSamplingIntervalForPutDocumentStats()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v2, "sampling_interval_for_put_document_stats"

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalDefault()I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    monitor-exit v0

    .line 20
    return p0

    .line 21
    :catchall_14
    move-exception p0

    .line 22
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    .line 23
    throw p0
.end method

.method public final getCachedTimeOptimizeThresholdMs()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "time_optimize_threshold"

    .line 10
    .line 11
    const v2, 0x240c8400

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    monitor-exit v0

    .line 19
    return p0

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    .line 22
    throw p0
.end method

.method public final getCompressionLevel()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "icing_compression_level"

    .line 10
    .line 11
    const/4 v2, 0x3

    .line 12
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    monitor-exit v0

    .line 17
    return p0

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    .line 20
    throw p0
.end method

.method public final getCompressionThresholdBytes()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "compression_threshold_bytes"

    .line 10
    .line 11
    const/16 v2, 0x258

    .line 12
    .line 13
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    monitor-exit v0

    .line 18
    return p0

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    .line 21
    throw p0
.end method

.method public final getDocumentCountLimitStartThreshold()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "limit_config_document_count_limit_start_threshold"

    .line 10
    .line 11
    const v2, 0x1e8480

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    monitor-exit v0

    .line 19
    return p0

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    .line 22
    throw p0
.end method

.method public final getEmbeddingIndexNumShards()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "embedding_index_num_shards"

    .line 10
    .line 11
    const/16 v2, 0x20

    .line 12
    .line 13
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    monitor-exit v0

    .line 18
    return p0

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    .line 21
    throw p0
.end method

.method public final getIntegerIndexBucketSplitThreshold()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "icing_integer_index_bucket_split_threshold"

    .line 10
    .line 11
    const/high16 v2, 0x10000

    .line 12
    .line 13
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    monitor-exit v0

    .line 18
    return p0

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    .line 21
    throw p0
.end method

.method public final getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "lightweight_persist_type"

    .line 10
    .line 11
    sget-object v2, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->RECOVERY_PROOF:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 12
    .line 13
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->getNumber()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    monitor-exit v0

    .line 26
    return-object p0

    .line 27
    :catchall_1a
    move-exception p0

    .line 28
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1a

    .line 29
    throw p0
.end method

.method public final getLiteIndexSortAtIndexing()Z
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "icing_lite_index_sort_at_indexing"

    .line 10
    .line 11
    const/4 v2, 0x1

    .line 12
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    monitor-exit v0

    .line 17
    return p0

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    .line 20
    throw p0
.end method

.method public final getLiteIndexSortSize()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "icing_lite_index_sort_size"

    .line 10
    .line 11
    const/16 v2, 0x2000

    .line 12
    .line 13
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    monitor-exit v0

    .line 18
    return p0

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    .line 21
    throw p0
.end method

.method public final getMaxDocumentSizeBytes()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "limit_config_max_document_size_bytes"

    .line 10
    .line 11
    const/high16 v2, 0x80000

    .line 12
    .line 13
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    monitor-exit v0

    .line 18
    return p0

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    .line 21
    throw p0
.end method

.method public final getMaxOpenBlobCount()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "max_open_blob_count"

    .line 10
    .line 11
    const/16 v2, 0xfa

    .line 12
    .line 13
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    monitor-exit v0

    .line 18
    return p0

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    .line 21
    throw p0
.end method

.method public final getMaxSuggestionCount()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "limit_config_max_suggestion_count"

    .line 10
    .line 11
    const/16 v2, 0x4e20

    .line 12
    .line 13
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    monitor-exit v0

    .line 18
    return p0

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    .line 21
    throw p0
.end method

.method public final getOrphanBlobTimeToLiveMs()J
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "orphan_blob_time_to_live_ms"

    .line 10
    .line 11
    const-wide/32 v2, 0x240c8400

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    .line 15
    .line 16
    .line 17
    move-result-wide v1

    .line 18
    monitor-exit v0

    .line 19
    return-wide v1

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    .line 22
    throw p0
.end method

.method public final getPerPackageDocumentCountLimit()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "limit_config_per_package_document_count_limit"

    .line 10
    .line 11
    const v2, 0x13880

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    monitor-exit v0

    .line 19
    return p0

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    .line 22
    throw p0
.end method

.method public final getUseNewQualifiedIdJoinIndex()Z
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "use_new_qualified_id_join_index"

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    monitor-exit v0

    .line 17
    return p0

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    .line 20
    throw p0
.end method

.method public final getUsePersistentHashMap()Z
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "icing_use_persistent_hashmap"

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    monitor-exit v0

    .line 17
    return p0

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    .line 20
    throw p0
.end method

.method public final getUsePreMappingWithFileBackedVector()Z
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "icing_use_pre_mapping_with_file_backed_vector"

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    monitor-exit v0

    .line 17
    return p0

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    .line 20
    throw p0
.end method

.method public final shouldRetrieveParentInfo()Z
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 8
    .line 9
    const-string v1, "should_retrieve_parent_info"

    .line 10
    .line 11
    const/4 v2, 0x1

    .line 12
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    monitor-exit v0

    .line 17
    return p0

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    .line 20
    throw p0
.end method

.method public final throwIfClosedLocked()V
    .registers 2

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mIsClosedLocked:Z

    .line 2
    .line 3
    if-nez p0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 7
    .line 8
    const-string v0, "Trying to use a closed AppSearchConfig instance."

    .line 9
    .line 10
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    throw p0
.end method

.method public final updateCachedValues(Landroid/provider/DeviceConfig$Properties;)V
    .registers 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-virtual {v1}, Landroid/provider/DeviceConfig$Properties;->getKeyset()Ljava/util/Set;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    :cond_c
    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    if-eqz v3, :cond_648

    .line 18
    .line 19
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    check-cast v3, Ljava/lang/String;

    .line 24
    .line 25
    const/4 v4, 0x0

    .line 26
    invoke-virtual {v1, v3, v4}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    if-nez v4, :cond_20

    .line 31
    .line 32
    goto :goto_c

    .line 33
    :cond_20
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    const/high16 v5, 0x80000

    .line 38
    .line 39
    const v6, 0x7fffffff

    .line 40
    .line 41
    .line 42
    const/4 v7, 0x1

    .line 43
    const/4 v8, 0x0

    .line 44
    sparse-switch v4, :sswitch_data_64c

    .line 45
    .line 46
    .line 47
    goto :goto_c

    .line 48
    :sswitch_2f
    const-string v4, "icing_use_pre_mapping_with_file_backed_vector"

    .line 49
    .line 50
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result v4

    .line 54
    if-eqz v4, :cond_c

    .line 55
    .line 56
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 57
    .line 58
    monitor-enter v4

    .line 59
    :try_start_3a
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 60
    .line 61
    invoke-virtual {v1, v3, v8}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    .line 62
    .line 63
    .line 64
    move-result v6

    .line 65
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 66
    .line 67
    .line 68
    monitor-exit v4

    .line 69
    goto :goto_c

    .line 70
    :catchall_45
    move-exception v0

    .line 71
    monitor-exit v4
    :try_end_47
    .catchall {:try_start_3a .. :try_end_47} :catchall_45

    .line 72
    throw v0

    .line 73
    :sswitch_48
    const-string v4, "fully_persist_job_interval"

    .line 74
    .line 75
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v4

    .line 79
    if-eqz v4, :cond_c

    .line 80
    .line 81
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 82
    .line 83
    monitor-enter v4

    .line 84
    :try_start_53
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 85
    .line 86
    const-wide/32 v6, 0x5265c00

    .line 87
    .line 88
    .line 89
    invoke-virtual {v1, v3, v6, v7}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    .line 90
    .line 91
    .line 92
    move-result-wide v6

    .line 93
    invoke-virtual {v5, v3, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 94
    .line 95
    .line 96
    monitor-exit v4

    .line 97
    goto :goto_c

    .line 98
    :catchall_61
    move-exception v0

    .line 99
    monitor-exit v4
    :try_end_63
    .catchall {:try_start_53 .. :try_end_63} :catchall_61

    .line 100
    throw v0

    .line 101
    :sswitch_64
    const-string v4, "limit_config_max_suggestion_count"

    .line 102
    .line 103
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v4

    .line 107
    if-eqz v4, :cond_c

    .line 108
    .line 109
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 110
    .line 111
    monitor-enter v4

    .line 112
    :try_start_6f
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 113
    .line 114
    const/16 v6, 0x4e20

    .line 115
    .line 116
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 117
    .line 118
    .line 119
    move-result v6

    .line 120
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 121
    .line 122
    .line 123
    monitor-exit v4

    .line 124
    goto :goto_c

    .line 125
    :catchall_7c
    move-exception v0

    .line 126
    monitor-exit v4
    :try_end_7e
    .catchall {:try_start_6f .. :try_end_7e} :catchall_7c

    .line 127
    throw v0

    .line 128
    :sswitch_7f
    const-string v4, "max_doc_count_optimize_threshold"

    .line 129
    .line 130
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    move-result v4

    .line 134
    if-eqz v4, :cond_c

    .line 135
    .line 136
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 137
    .line 138
    monitor-enter v4

    .line 139
    :try_start_8a
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 140
    .line 141
    const-wide/32 v6, 0x7a120

    .line 142
    .line 143
    .line 144
    invoke-virtual {v1, v3, v6, v7}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    .line 145
    .line 146
    .line 147
    move-result-wide v6

    .line 148
    invoke-virtual {v5, v3, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 149
    .line 150
    .line 151
    monitor-exit v4

    .line 152
    goto/16 :goto_c

    .line 153
    .line 154
    :catchall_99
    move-exception v0

    .line 155
    monitor-exit v4
    :try_end_9b
    .catchall {:try_start_8a .. :try_end_9b} :catchall_99

    .line 156
    throw v0

    .line 157
    :sswitch_9c
    const-string v4, "embedding_index_num_shards"

    .line 158
    .line 159
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 160
    .line 161
    .line 162
    move-result v4

    .line 163
    if-eqz v4, :cond_c

    .line 164
    .line 165
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 166
    .line 167
    monitor-enter v4

    .line 168
    :try_start_a7
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 169
    .line 170
    const/16 v6, 0x20

    .line 171
    .line 172
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 173
    .line 174
    .line 175
    move-result v6

    .line 176
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 177
    .line 178
    .line 179
    monitor-exit v4

    .line 180
    goto/16 :goto_c

    .line 181
    .line 182
    :catchall_b5
    move-exception v0

    .line 183
    monitor-exit v4
    :try_end_b7
    .catchall {:try_start_a7 .. :try_end_b7} :catchall_b5

    .line 184
    throw v0

    .line 185
    :sswitch_b8
    const-string v4, "rate_limit_enabled"

    .line 186
    .line 187
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 188
    .line 189
    .line 190
    move-result v4

    .line 191
    if-eqz v4, :cond_c

    .line 192
    .line 193
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 194
    .line 195
    monitor-enter v4

    .line 196
    :try_start_c3
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 197
    .line 198
    invoke-virtual {v1, v3, v8}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    .line 199
    .line 200
    .line 201
    move-result v6

    .line 202
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 203
    .line 204
    .line 205
    monitor-exit v4

    .line 206
    goto/16 :goto_c

    .line 207
    .line 208
    :catchall_cf
    move-exception v0

    .line 209
    monitor-exit v4
    :try_end_d1
    .catchall {:try_start_c3 .. :try_end_d1} :catchall_cf

    .line 210
    throw v0

    .line 211
    :sswitch_d2
    const-string v4, "sampling_interval_for_global_search_stats"

    .line 212
    .line 213
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 214
    .line 215
    .line 216
    move-result v4

    .line 217
    if-eqz v4, :cond_c

    .line 218
    .line 219
    goto/16 :goto_515

    .line 220
    .line 221
    :sswitch_dc
    const-string v4, "max_bytes_optimize_threshold"

    .line 222
    .line 223
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 224
    .line 225
    .line 226
    move-result v4

    .line 227
    if-eqz v4, :cond_c

    .line 228
    .line 229
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 230
    .line 231
    monitor-enter v4

    .line 232
    :try_start_e7
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 233
    .line 234
    const-wide/32 v6, 0x20000000

    .line 235
    .line 236
    .line 237
    invoke-virtual {v1, v3, v6, v7}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    .line 238
    .line 239
    .line 240
    move-result-wide v6

    .line 241
    invoke-virtual {v5, v3, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 242
    .line 243
    .line 244
    monitor-exit v4

    .line 245
    goto/16 :goto_c

    .line 246
    .line 247
    :catchall_f6
    move-exception v0

    .line 248
    monitor-exit v4
    :try_end_f8
    .catchall {:try_start_e7 .. :try_end_f8} :catchall_f6

    .line 249
    throw v0

    .line 250
    :sswitch_f9
    const-string v4, "sampling_interval_for_put_document_stats"

    .line 251
    .line 252
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 253
    .line 254
    .line 255
    move-result v4

    .line 256
    if-eqz v4, :cond_c

    .line 257
    .line 258
    goto/16 :goto_515

    .line 259
    .line 260
    :sswitch_103
    const-string v4, "rate_limit_task_queue_per_package_capacity_percentage"

    .line 261
    .line 262
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 263
    .line 264
    .line 265
    move-result v4

    .line 266
    if-eqz v4, :cond_c

    .line 267
    .line 268
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 269
    .line 270
    monitor-enter v4

    .line 271
    :try_start_10e
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 272
    .line 273
    const/high16 v6, 0x3f800000    # 1.0f

    .line 274
    .line 275
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getFloat(Ljava/lang/String;F)F

    .line 276
    .line 277
    .line 278
    move-result v6

    .line 279
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 280
    .line 281
    .line 282
    monitor-exit v4

    .line 283
    goto/16 :goto_c

    .line 284
    .line 285
    :catchall_11c
    move-exception v0

    .line 286
    monitor-exit v4
    :try_end_11e
    .catchall {:try_start_10e .. :try_end_11e} :catchall_11c

    .line 287
    throw v0

    .line 288
    :sswitch_11f
    const-string v4, "icing_optimize_rebuild_index_threshold"

    .line 289
    .line 290
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 291
    .line 292
    .line 293
    move-result v4

    .line 294
    if-eqz v4, :cond_c

    .line 295
    .line 296
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 297
    .line 298
    monitor-enter v4

    .line 299
    :try_start_12a
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 300
    .line 301
    const v6, 0x3f666666    # 0.9f

    .line 302
    .line 303
    .line 304
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getFloat(Ljava/lang/String;F)F

    .line 305
    .line 306
    .line 307
    move-result v6

    .line 308
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 309
    .line 310
    .line 311
    monitor-exit v4

    .line 312
    goto/16 :goto_c

    .line 313
    .line 314
    :catchall_139
    move-exception v0

    .line 315
    monitor-exit v4
    :try_end_13b
    .catchall {:try_start_12a .. :try_end_13b} :catchall_139

    .line 316
    throw v0

    .line 317
    :sswitch_13c
    const-string v4, "denylist"

    .line 318
    .line 319
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 320
    .line 321
    .line 322
    move-result v4

    .line 323
    if-eqz v4, :cond_c

    .line 324
    .line 325
    const-string v4, ""

    .line 326
    .line 327
    invoke-virtual {v1, v3, v4}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object v3

    .line 331
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 332
    .line 333
    .line 334
    move-result v4

    .line 335
    if-eqz v4, :cond_154

    .line 336
    .line 337
    sget-object v3, Lcom/android/server/appsearch/Denylist;->EMPTY_INSTANCE:Lcom/android/server/appsearch/Denylist;

    .line 338
    .line 339
    goto/16 :goto_270

    .line 340
    .line 341
    :cond_154
    new-instance v4, Lcom/android/server/appsearch/Denylist;

    .line 342
    .line 343
    invoke-direct {v4}, Lcom/android/server/appsearch/Denylist;-><init>()V

    .line 344
    .line 345
    .line 346
    const-string v5, "There were no valid api types for this entry: "

    .line 347
    .line 348
    const-string v6, "apis"

    .line 349
    .line 350
    const-string v7, "AppSearchDenylist"

    .line 351
    .line 352
    const-string v9, ";"

    .line 353
    .line 354
    invoke-virtual {v3, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 355
    .line 356
    .line 357
    move-result-object v3

    .line 358
    move v9, v8

    .line 359
    :goto_166
    array-length v10, v3

    .line 360
    if-ge v9, v10, :cond_26f

    .line 361
    .line 362
    aget-object v10, v3, v9

    .line 363
    .line 364
    new-instance v11, Ljava/lang/StringBuilder;

    .line 365
    .line 366
    const-string v12, "?"

    .line 367
    .line 368
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 369
    .line 370
    .line 371
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 372
    .line 373
    .line 374
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 375
    .line 376
    .line 377
    move-result-object v11

    .line 378
    invoke-static {v11}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 379
    .line 380
    .line 381
    move-result-object v11

    .line 382
    invoke-virtual {v11}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    .line 383
    .line 384
    .line 385
    move-result-object v12

    .line 386
    sget-object v13, Lcom/android/server/appsearch/Denylist;->KNOWN_KEYS:Ljava/util/Set;

    .line 387
    .line 388
    check-cast v13, Landroid/util/ArraySet;

    .line 389
    .line 390
    invoke-virtual {v13, v12}, Landroid/util/ArraySet;->containsAll(Ljava/util/Collection;)Z

    .line 391
    .line 392
    .line 393
    move-result v13

    .line 394
    if-nez v13, :cond_19e

    .line 395
    .line 396
    new-instance v11, Ljava/lang/StringBuilder;

    .line 397
    .line 398
    const-string v12, "An unknown key(s) was found in this entry: "

    .line 399
    .line 400
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 401
    .line 402
    .line 403
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    .line 405
    .line 406
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 407
    .line 408
    .line 409
    move-result-object v10

    .line 410
    invoke-static {v7, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    .line 412
    .line 413
    goto/16 :goto_26a

    .line 414
    .line 415
    :cond_19e
    const-string v13, "pkg"

    .line 416
    .line 417
    invoke-virtual {v11, v13}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    .line 418
    .line 419
    .line 420
    move-result-object v13

    .line 421
    const-string v14, "db"

    .line 422
    .line 423
    invoke-virtual {v11, v14}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    .line 424
    .line 425
    .line 426
    move-result-object v14

    .line 427
    if-nez v13, :cond_1c1

    .line 428
    .line 429
    if-nez v14, :cond_1c1

    .line 430
    .line 431
    new-instance v11, Ljava/lang/StringBuilder;

    .line 432
    .line 433
    const-string v12, "The parameters \'pkg\' and \'db\' were both missing for this entry: "

    .line 434
    .line 435
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 436
    .line 437
    .line 438
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 439
    .line 440
    .line 441
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 442
    .line 443
    .line 444
    move-result-object v10

    .line 445
    invoke-static {v7, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    .line 447
    .line 448
    goto/16 :goto_26a

    .line 449
    .line 450
    :cond_1c1
    invoke-interface {v12, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 451
    .line 452
    .line 453
    move-result v12

    .line 454
    if-nez v12, :cond_1da

    .line 455
    .line 456
    new-instance v11, Ljava/lang/StringBuilder;

    .line 457
    .line 458
    const-string v12, "The parameter \'apis\' was missing for this entry: "

    .line 459
    .line 460
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 461
    .line 462
    .line 463
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 464
    .line 465
    .line 466
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 467
    .line 468
    .line 469
    move-result-object v10

    .line 470
    invoke-static {v7, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    .line 472
    .line 473
    goto/16 :goto_26a

    .line 474
    .line 475
    :cond_1da
    invoke-virtual {v11, v6}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    .line 476
    .line 477
    .line 478
    move-result-object v11

    .line 479
    if-nez v11, :cond_1f1

    .line 480
    .line 481
    new-instance v11, Ljava/lang/StringBuilder;

    .line 482
    .line 483
    invoke-direct {v11, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 484
    .line 485
    .line 486
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 487
    .line 488
    .line 489
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 490
    .line 491
    .line 492
    move-result-object v10

    .line 493
    invoke-static {v7, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    .line 495
    .line 496
    goto/16 :goto_26a

    .line 497
    .line 498
    :cond_1f1
    const-string v12, ","

    .line 499
    .line 500
    invoke-virtual {v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 501
    .line 502
    .line 503
    move-result-object v11

    .line 504
    new-instance v12, Landroid/util/ArraySet;

    .line 505
    .line 506
    array-length v15, v11

    .line 507
    invoke-direct {v12, v15}, Landroid/util/ArraySet;-><init>(I)V

    .line 508
    .line 509
    .line 510
    move v15, v8

    .line 511
    :goto_1fe
    array-length v8, v11

    .line 512
    if-ge v15, v8, :cond_213

    .line 513
    .line 514
    aget-object v8, v11, v15

    .line 515
    .line 516
    invoke-static {v8}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->getApiCallTypeFromName(Ljava/lang/String;)I

    .line 517
    .line 518
    .line 519
    move-result v8

    .line 520
    if-eqz v8, :cond_210

    .line 521
    .line 522
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 523
    .line 524
    .line 525
    move-result-object v8

    .line 526
    invoke-virtual {v12, v8}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 527
    .line 528
    .line 529
    :cond_210
    add-int/lit8 v15, v15, 0x1

    .line 530
    .line 531
    goto :goto_1fe

    .line 532
    :cond_213
    invoke-virtual {v12}, Landroid/util/ArraySet;->isEmpty()Z

    .line 533
    .line 534
    .line 535
    move-result v8

    .line 536
    if-eqz v8, :cond_229

    .line 537
    .line 538
    new-instance v8, Ljava/lang/StringBuilder;

    .line 539
    .line 540
    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 541
    .line 542
    .line 543
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 544
    .line 545
    .line 546
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 547
    .line 548
    .line 549
    move-result-object v8

    .line 550
    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    .line 552
    .line 553
    goto :goto_26a

    .line 554
    :cond_229
    if-eqz v13, :cond_243

    .line 555
    .line 556
    if-eqz v14, :cond_243

    .line 557
    .line 558
    invoke-static {v13, v14}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 559
    .line 560
    .line 561
    move-result-object v8

    .line 562
    iget-object v10, v4, Lcom/android/server/appsearch/Denylist;->deniedPrefixes:Ljava/util/Map;

    .line 563
    .line 564
    new-instance v11, Lcom/android/server/appsearch/Denylist$$ExternalSyntheticLambda0;

    .line 565
    .line 566
    const/4 v13, 0x0

    .line 567
    invoke-direct {v11, v13}, Lcom/android/server/appsearch/Denylist$$ExternalSyntheticLambda0;-><init>(I)V

    .line 568
    .line 569
    .line 570
    invoke-interface {v10, v8, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 571
    .line 572
    .line 573
    move-result-object v8

    .line 574
    check-cast v8, Ljava/util/Set;

    .line 575
    .line 576
    invoke-interface {v8, v12}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 577
    .line 578
    .line 579
    goto :goto_26a

    .line 580
    :cond_243
    if-eqz v13, :cond_257

    .line 581
    .line 582
    iget-object v8, v4, Lcom/android/server/appsearch/Denylist;->deniedPackages:Ljava/util/Map;

    .line 583
    .line 584
    new-instance v10, Lcom/android/server/appsearch/Denylist$$ExternalSyntheticLambda0;

    .line 585
    .line 586
    const/4 v11, 0x1

    .line 587
    invoke-direct {v10, v11}, Lcom/android/server/appsearch/Denylist$$ExternalSyntheticLambda0;-><init>(I)V

    .line 588
    .line 589
    .line 590
    invoke-interface {v8, v13, v10}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 591
    .line 592
    .line 593
    move-result-object v8

    .line 594
    check-cast v8, Ljava/util/Set;

    .line 595
    .line 596
    invoke-interface {v8, v12}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 597
    .line 598
    .line 599
    goto :goto_26a

    .line 600
    :cond_257
    if-eqz v14, :cond_26a

    .line 601
    .line 602
    iget-object v8, v4, Lcom/android/server/appsearch/Denylist;->deniedDatabases:Ljava/util/Map;

    .line 603
    .line 604
    new-instance v10, Lcom/android/server/appsearch/Denylist$$ExternalSyntheticLambda0;

    .line 605
    .line 606
    const/4 v11, 0x2

    .line 607
    invoke-direct {v10, v11}, Lcom/android/server/appsearch/Denylist$$ExternalSyntheticLambda0;-><init>(I)V

    .line 608
    .line 609
    .line 610
    invoke-interface {v8, v14, v10}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 611
    .line 612
    .line 613
    move-result-object v8

    .line 614
    check-cast v8, Ljava/util/Set;

    .line 615
    .line 616
    invoke-interface {v8, v12}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 617
    .line 618
    .line 619
    :cond_26a
    :goto_26a
    add-int/lit8 v9, v9, 0x1

    .line 620
    .line 621
    const/4 v8, 0x0

    .line 622
    goto/16 :goto_166

    .line 623
    .line 624
    :cond_26f
    move-object v3, v4

    .line 625
    :goto_270
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 626
    .line 627
    monitor-enter v4

    .line 628
    :try_start_273
    iput-object v3, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mDenylistLocked:Lcom/android/server/appsearch/Denylist;

    .line 629
    .line 630
    monitor-exit v4

    .line 631
    goto/16 :goto_c

    .line 632
    .line 633
    :catchall_278
    move-exception v0

    .line 634
    monitor-exit v4
    :try_end_27a
    .catchall {:try_start_273 .. :try_end_27a} :catchall_278

    .line 635
    throw v0

    .line 636
    :sswitch_27b
    const-string v4, "sampling_interval_for_initialize_stats"

    .line 637
    .line 638
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 639
    .line 640
    .line 641
    move-result v4

    .line 642
    if-eqz v4, :cond_c

    .line 643
    .line 644
    goto/16 :goto_515

    .line 645
    .line 646
    :sswitch_285
    const-string v4, "limit_config_per_package_document_count_limit"

    .line 647
    .line 648
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 649
    .line 650
    .line 651
    move-result v4

    .line 652
    if-eqz v4, :cond_c

    .line 653
    .line 654
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 655
    .line 656
    monitor-enter v4

    .line 657
    :try_start_290
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 658
    .line 659
    const v6, 0x13880

    .line 660
    .line 661
    .line 662
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 663
    .line 664
    .line 665
    move-result v6

    .line 666
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 667
    .line 668
    .line 669
    monitor-exit v4

    .line 670
    goto/16 :goto_c

    .line 671
    .line 672
    :catchall_29f
    move-exception v0

    .line 673
    monitor-exit v4
    :try_end_2a1
    .catchall {:try_start_290 .. :try_end_2a1} :catchall_29f

    .line 674
    throw v0

    .line 675
    :sswitch_2a2
    const-string v4, "icing_lite_index_sort_at_indexing"

    .line 676
    .line 677
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 678
    .line 679
    .line 680
    move-result v4

    .line 681
    if-eqz v4, :cond_c

    .line 682
    .line 683
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 684
    .line 685
    monitor-enter v4

    .line 686
    :try_start_2ad
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 687
    .line 688
    invoke-virtual {v1, v3, v7}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    .line 689
    .line 690
    .line 691
    move-result v6

    .line 692
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 693
    .line 694
    .line 695
    monitor-exit v4

    .line 696
    goto/16 :goto_c

    .line 697
    .line 698
    :catchall_2b9
    move-exception v0

    .line 699
    monitor-exit v4
    :try_end_2bb
    .catchall {:try_start_2ad .. :try_end_2bb} :catchall_2b9

    .line 700
    throw v0

    .line 701
    :sswitch_2bc
    const-string v4, "icing_max_page_bytes_limit"

    .line 702
    .line 703
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 704
    .line 705
    .line 706
    move-result v4

    .line 707
    if-eqz v4, :cond_c

    .line 708
    .line 709
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 710
    .line 711
    monitor-enter v4

    .line 712
    :try_start_2c7
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 713
    .line 714
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 715
    .line 716
    .line 717
    move-result v6

    .line 718
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 719
    .line 720
    .line 721
    monitor-exit v4

    .line 722
    goto/16 :goto_c

    .line 723
    .line 724
    :catchall_2d3
    move-exception v0

    .line 725
    monitor-exit v4
    :try_end_2d5
    .catchall {:try_start_2c7 .. :try_end_2d5} :catchall_2d3

    .line 726
    throw v0

    .line 727
    :sswitch_2d6
    const-string v4, "time_optimize_threshold"

    .line 728
    .line 729
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 730
    .line 731
    .line 732
    move-result v4

    .line 733
    if-eqz v4, :cond_c

    .line 734
    .line 735
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 736
    .line 737
    monitor-enter v4

    .line 738
    :try_start_2e1
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 739
    .line 740
    const v6, 0x240c8400

    .line 741
    .line 742
    .line 743
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 744
    .line 745
    .line 746
    move-result v6

    .line 747
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 748
    .line 749
    .line 750
    monitor-exit v4

    .line 751
    goto/16 :goto_c

    .line 752
    .line 753
    :catchall_2f0
    move-exception v0

    .line 754
    monitor-exit v4
    :try_end_2f2
    .catchall {:try_start_2e1 .. :try_end_2f2} :catchall_2f0

    .line 755
    throw v0

    .line 756
    :sswitch_2f3
    const-string v4, "min_time_interval_between_samples_millis"

    .line 757
    .line 758
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 759
    .line 760
    .line 761
    move-result v4

    .line 762
    if-eqz v4, :cond_c

    .line 763
    .line 764
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 765
    .line 766
    monitor-enter v4

    .line 767
    :try_start_2fe
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 768
    .line 769
    const-wide/16 v6, 0x32

    .line 770
    .line 771
    invoke-virtual {v1, v3, v6, v7}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    .line 772
    .line 773
    .line 774
    move-result-wide v6

    .line 775
    invoke-virtual {v5, v3, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 776
    .line 777
    .line 778
    monitor-exit v4

    .line 779
    goto/16 :goto_c

    .line 780
    .line 781
    :catchall_30c
    move-exception v0

    .line 782
    monitor-exit v4
    :try_end_30e
    .catchall {:try_start_2fe .. :try_end_30e} :catchall_30c

    .line 783
    throw v0

    .line 784
    :sswitch_30f
    const-string v4, "icing_lite_index_sort_size"

    .line 785
    .line 786
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 787
    .line 788
    .line 789
    move-result v4

    .line 790
    if-eqz v4, :cond_c

    .line 791
    .line 792
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 793
    .line 794
    monitor-enter v4

    .line 795
    :try_start_31a
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 796
    .line 797
    const/16 v6, 0x2000

    .line 798
    .line 799
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 800
    .line 801
    .line 802
    move-result v6

    .line 803
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 804
    .line 805
    .line 806
    monitor-exit v4

    .line 807
    goto/16 :goto_c

    .line 808
    .line 809
    :catchall_328
    move-exception v0

    .line 810
    monitor-exit v4
    :try_end_32a
    .catchall {:try_start_31a .. :try_end_32a} :catchall_328

    .line 811
    throw v0

    .line 812
    :sswitch_32b
    const-string v4, "bytes_optimize_threshold"

    .line 813
    .line 814
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 815
    .line 816
    .line 817
    move-result v4

    .line 818
    if-eqz v4, :cond_c

    .line 819
    .line 820
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 821
    .line 822
    monitor-enter v4

    .line 823
    :try_start_336
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 824
    .line 825
    const/high16 v6, 0xa00000

    .line 826
    .line 827
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 828
    .line 829
    .line 830
    move-result v6

    .line 831
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 832
    .line 833
    .line 834
    monitor-exit v4

    .line 835
    goto/16 :goto_c

    .line 836
    .line 837
    :catchall_344
    move-exception v0

    .line 838
    monitor-exit v4
    :try_end_346
    .catchall {:try_start_336 .. :try_end_346} :catchall_344

    .line 839
    throw v0

    .line 840
    :sswitch_347
    const-string v4, "sampling_interval_for_search_stats"

    .line 841
    .line 842
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 843
    .line 844
    .line 845
    move-result v4

    .line 846
    if-eqz v4, :cond_c

    .line 847
    .line 848
    goto/16 :goto_515

    .line 849
    .line 850
    :sswitch_351
    const-string v4, "icing_integer_index_bucket_split_threshold"

    .line 851
    .line 852
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 853
    .line 854
    .line 855
    move-result v4

    .line 856
    if-eqz v4, :cond_c

    .line 857
    .line 858
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 859
    .line 860
    monitor-enter v4

    .line 861
    :try_start_35c
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 862
    .line 863
    const/high16 v6, 0x10000

    .line 864
    .line 865
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 866
    .line 867
    .line 868
    move-result v6

    .line 869
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 870
    .line 871
    .line 872
    monitor-exit v4

    .line 873
    goto/16 :goto_c

    .line 874
    .line 875
    :catchall_36a
    move-exception v0

    .line 876
    monitor-exit v4
    :try_end_36c
    .catchall {:try_start_35c .. :try_end_36c} :catchall_36a

    .line 877
    throw v0

    .line 878
    :sswitch_36d
    const-string v4, "rate_limit_task_queue_total_capacity"

    .line 879
    .line 880
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 881
    .line 882
    .line 883
    move-result v4

    .line 884
    if-eqz v4, :cond_c

    .line 885
    .line 886
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 887
    .line 888
    monitor-enter v4

    .line 889
    :try_start_378
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 890
    .line 891
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 892
    .line 893
    .line 894
    move-result v6

    .line 895
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 896
    .line 897
    .line 898
    monitor-exit v4

    .line 899
    goto/16 :goto_c

    .line 900
    .line 901
    :catchall_384
    move-exception v0

    .line 902
    monitor-exit v4
    :try_end_386
    .catchall {:try_start_378 .. :try_end_386} :catchall_384

    .line 903
    throw v0

    .line 904
    :sswitch_387
    const-string v4, "should_retrieve_parent_info"

    .line 905
    .line 906
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 907
    .line 908
    .line 909
    move-result v4

    .line 910
    if-eqz v4, :cond_c

    .line 911
    .line 912
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 913
    .line 914
    monitor-enter v4

    .line 915
    :try_start_392
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 916
    .line 917
    invoke-virtual {v1, v3, v7}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    .line 918
    .line 919
    .line 920
    move-result v6

    .line 921
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 922
    .line 923
    .line 924
    monitor-exit v4

    .line 925
    goto/16 :goto_c

    .line 926
    .line 927
    :catchall_39e
    move-exception v0

    .line 928
    monitor-exit v4
    :try_end_3a0
    .catchall {:try_start_392 .. :try_end_3a0} :catchall_39e

    .line 929
    throw v0

    .line 930
    :sswitch_3a1
    const-string v4, "rate_limit_api_costs"

    .line 931
    .line 932
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 933
    .line 934
    .line 935
    move-result v4

    .line 936
    if-eqz v4, :cond_c

    .line 937
    .line 938
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 939
    .line 940
    monitor-enter v4

    .line 941
    :try_start_3ac
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 942
    .line 943
    const-string v6, ""

    .line 944
    .line 945
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 946
    .line 947
    .line 948
    move-result-object v6

    .line 949
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 950
    .line 951
    .line 952
    monitor-exit v4

    .line 953
    goto/16 :goto_c

    .line 954
    .line 955
    :catchall_3ba
    move-exception v0

    .line 956
    monitor-exit v4
    :try_end_3bc
    .catchall {:try_start_3ac .. :try_end_3bc} :catchall_3ba

    .line 957
    throw v0

    .line 958
    :sswitch_3bd
    const-string v4, "icing_compression_level"

    .line 959
    .line 960
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 961
    .line 962
    .line 963
    move-result v4

    .line 964
    if-eqz v4, :cond_c

    .line 965
    .line 966
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 967
    .line 968
    monitor-enter v4

    .line 969
    :try_start_3c8
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 970
    .line 971
    const/4 v6, 0x3

    .line 972
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 973
    .line 974
    .line 975
    move-result v6

    .line 976
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 977
    .line 978
    .line 979
    monitor-exit v4

    .line 980
    goto/16 :goto_c

    .line 981
    .line 982
    :catchall_3d5
    move-exception v0

    .line 983
    monitor-exit v4
    :try_end_3d7
    .catchall {:try_start_3c8 .. :try_end_3d7} :catchall_3d5

    .line 984
    throw v0

    .line 985
    :sswitch_3d8
    const-string v4, "max_open_blob_count"

    .line 986
    .line 987
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 988
    .line 989
    .line 990
    move-result v4

    .line 991
    if-eqz v4, :cond_c

    .line 992
    .line 993
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 994
    .line 995
    monitor-enter v4

    .line 996
    :try_start_3e3
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 997
    .line 998
    const/16 v6, 0xfa

    .line 999
    .line 1000
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1001
    .line 1002
    .line 1003
    move-result v6

    .line 1004
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1005
    .line 1006
    .line 1007
    monitor-exit v4

    .line 1008
    goto/16 :goto_c

    .line 1009
    .line 1010
    :catchall_3f1
    move-exception v0

    .line 1011
    monitor-exit v4
    :try_end_3f3
    .catchall {:try_start_3e3 .. :try_end_3f3} :catchall_3f1

    .line 1012
    throw v0

    .line 1013
    :sswitch_3f4
    const-string v4, "lightweight_persist_type"

    .line 1014
    .line 1015
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1016
    .line 1017
    .line 1018
    move-result v4

    .line 1019
    if-eqz v4, :cond_c

    .line 1020
    .line 1021
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1022
    .line 1023
    monitor-enter v4

    .line 1024
    :try_start_3ff
    sget-object v5, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->RECOVERY_PROOF:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 1025
    .line 1026
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->getNumber()I

    .line 1027
    .line 1028
    .line 1029
    move-result v5

    .line 1030
    invoke-virtual {v1, v3, v5}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1031
    .line 1032
    .line 1033
    move-result v5

    .line 1034
    invoke-static {v5}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 1035
    .line 1036
    .line 1037
    move-result-object v6

    .line 1038
    if-eqz v6, :cond_41b

    .line 1039
    .line 1040
    sget-object v7, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 1041
    .line 1042
    if-eq v6, v7, :cond_41b

    .line 1043
    .line 1044
    iget-object v6, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1045
    .line 1046
    invoke-virtual {v6, v3, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1047
    .line 1048
    .line 1049
    goto :goto_41b

    .line 1050
    :catchall_419
    move-exception v0

    .line 1051
    goto :goto_41e

    .line 1052
    :cond_41b
    :goto_41b
    monitor-exit v4

    .line 1053
    goto/16 :goto_c

    .line 1054
    .line 1055
    :goto_41e
    monitor-exit v4
    :try_end_41f
    .catchall {:try_start_3ff .. :try_end_41f} :catchall_419

    .line 1056
    throw v0

    .line 1057
    :sswitch_420
    const-string v4, "limit_config_document_count_limit_start_threshold"

    .line 1058
    .line 1059
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1060
    .line 1061
    .line 1062
    move-result v4

    .line 1063
    if-eqz v4, :cond_c

    .line 1064
    .line 1065
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1066
    .line 1067
    monitor-enter v4

    .line 1068
    :try_start_42b
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1069
    .line 1070
    const v6, 0x1e8480

    .line 1071
    .line 1072
    .line 1073
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1074
    .line 1075
    .line 1076
    move-result v6

    .line 1077
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1078
    .line 1079
    .line 1080
    monitor-exit v4

    .line 1081
    goto/16 :goto_c

    .line 1082
    .line 1083
    :catchall_43a
    move-exception v0

    .line 1084
    monitor-exit v4
    :try_end_43c
    .catchall {:try_start_42b .. :try_end_43c} :catchall_43a

    .line 1085
    throw v0

    .line 1086
    :sswitch_43d
    const-string v4, "sampling_interval_for_optimize_stats"

    .line 1087
    .line 1088
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1089
    .line 1090
    .line 1091
    move-result v4

    .line 1092
    if-eqz v4, :cond_c

    .line 1093
    .line 1094
    goto/16 :goto_515

    .line 1095
    .line 1096
    :sswitch_447
    const-string v4, "check_optimize_delay_millis"

    .line 1097
    .line 1098
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1099
    .line 1100
    .line 1101
    move-result v4

    .line 1102
    if-eqz v4, :cond_c

    .line 1103
    .line 1104
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1105
    .line 1106
    monitor-enter v4

    .line 1107
    :try_start_452
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1108
    .line 1109
    const-wide/32 v6, 0x493e0

    .line 1110
    .line 1111
    .line 1112
    invoke-virtual {v1, v3, v6, v7}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    .line 1113
    .line 1114
    .line 1115
    move-result-wide v6

    .line 1116
    invoke-virtual {v5, v3, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 1117
    .line 1118
    .line 1119
    monitor-exit v4

    .line 1120
    goto/16 :goto_c

    .line 1121
    .line 1122
    :catchall_461
    move-exception v0

    .line 1123
    monitor-exit v4
    :try_end_463
    .catchall {:try_start_452 .. :try_end_463} :catchall_461

    .line 1124
    throw v0

    .line 1125
    :sswitch_464
    const-string v4, "icing_use_persistent_hashmap"

    .line 1126
    .line 1127
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1128
    .line 1129
    .line 1130
    move-result v4

    .line 1131
    if-eqz v4, :cond_c

    .line 1132
    .line 1133
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1134
    .line 1135
    monitor-enter v4

    .line 1136
    :try_start_46f
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1137
    .line 1138
    const/4 v6, 0x0

    .line 1139
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    .line 1140
    .line 1141
    .line 1142
    move-result v6

    .line 1143
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1144
    .line 1145
    .line 1146
    monitor-exit v4

    .line 1147
    goto/16 :goto_c

    .line 1148
    .line 1149
    :catchall_47c
    move-exception v0

    .line 1150
    monitor-exit v4
    :try_end_47e
    .catchall {:try_start_46f .. :try_end_47e} :catchall_47c

    .line 1151
    throw v0

    .line 1152
    :sswitch_47f
    const-string v4, "doc_count_optimize_threshold"

    .line 1153
    .line 1154
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1155
    .line 1156
    .line 1157
    move-result v4

    .line 1158
    if-eqz v4, :cond_c

    .line 1159
    .line 1160
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1161
    .line 1162
    monitor-enter v4

    .line 1163
    :try_start_48a
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1164
    .line 1165
    const/16 v6, 0x2710

    .line 1166
    .line 1167
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1168
    .line 1169
    .line 1170
    move-result v6

    .line 1171
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1172
    .line 1173
    .line 1174
    monitor-exit v4

    .line 1175
    goto/16 :goto_c

    .line 1176
    .line 1177
    :catchall_498
    move-exception v0

    .line 1178
    monitor-exit v4
    :try_end_49a
    .catchall {:try_start_48a .. :try_end_49a} :catchall_498

    .line 1179
    throw v0

    .line 1180
    :sswitch_49b
    const-string v4, "use_new_qualified_id_join_index"

    .line 1181
    .line 1182
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1183
    .line 1184
    .line 1185
    move-result v4

    .line 1186
    if-eqz v4, :cond_c

    .line 1187
    .line 1188
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1189
    .line 1190
    monitor-enter v4

    .line 1191
    :try_start_4a6
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1192
    .line 1193
    const/4 v6, 0x0

    .line 1194
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    .line 1195
    .line 1196
    .line 1197
    move-result v6

    .line 1198
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1199
    .line 1200
    .line 1201
    monitor-exit v4

    .line 1202
    goto/16 :goto_c

    .line 1203
    .line 1204
    :catchall_4b3
    move-exception v0

    .line 1205
    monitor-exit v4
    :try_end_4b5
    .catchall {:try_start_4a6 .. :try_end_4b5} :catchall_4b3

    .line 1206
    throw v0

    .line 1207
    :sswitch_4b6
    const-string v4, "icing_use_read_only_search"

    .line 1208
    .line 1209
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1210
    .line 1211
    .line 1212
    move-result v4

    .line 1213
    if-eqz v4, :cond_c

    .line 1214
    .line 1215
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1216
    .line 1217
    monitor-enter v4

    .line 1218
    :try_start_4c1
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1219
    .line 1220
    invoke-virtual {v1, v3, v7}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    .line 1221
    .line 1222
    .line 1223
    move-result v6

    .line 1224
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1225
    .line 1226
    .line 1227
    monitor-exit v4

    .line 1228
    goto/16 :goto_c

    .line 1229
    .line 1230
    :catchall_4cd
    move-exception v0

    .line 1231
    monitor-exit v4
    :try_end_4cf
    .catchall {:try_start_4c1 .. :try_end_4cf} :catchall_4cd

    .line 1232
    throw v0

    .line 1233
    :sswitch_4d0
    const-string v4, "limit_config_max_document_size_bytes"

    .line 1234
    .line 1235
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1236
    .line 1237
    .line 1238
    move-result v4

    .line 1239
    if-eqz v4, :cond_c

    .line 1240
    .line 1241
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1242
    .line 1243
    monitor-enter v4

    .line 1244
    :try_start_4db
    iget-object v6, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1245
    .line 1246
    invoke-virtual {v1, v3, v5}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1247
    .line 1248
    .line 1249
    move-result v5

    .line 1250
    invoke-virtual {v6, v3, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1251
    .line 1252
    .line 1253
    monitor-exit v4

    .line 1254
    goto/16 :goto_c

    .line 1255
    .line 1256
    :catchall_4e7
    move-exception v0

    .line 1257
    monitor-exit v4
    :try_end_4e9
    .catchall {:try_start_4db .. :try_end_4e9} :catchall_4e7

    .line 1258
    throw v0

    .line 1259
    :sswitch_4ea
    const-string v4, "compression_mem_level"

    .line 1260
    .line 1261
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1262
    .line 1263
    .line 1264
    move-result v4

    .line 1265
    if-eqz v4, :cond_c

    .line 1266
    .line 1267
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1268
    .line 1269
    monitor-enter v4

    .line 1270
    :try_start_4f5
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1271
    .line 1272
    invoke-virtual {v1, v3, v7}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1273
    .line 1274
    .line 1275
    move-result v6

    .line 1276
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1277
    .line 1278
    .line 1279
    monitor-exit v4

    .line 1280
    goto/16 :goto_c

    .line 1281
    .line 1282
    :catchall_501
    move-exception v0

    .line 1283
    monitor-exit v4
    :try_end_503
    .catchall {:try_start_4f5 .. :try_end_503} :catchall_501

    .line 1284
    throw v0

    .line 1285
    :sswitch_504
    const-string v4, "sampling_interval_default"

    .line 1286
    .line 1287
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1288
    .line 1289
    .line 1290
    move-result v4

    .line 1291
    if-eqz v4, :cond_c

    .line 1292
    .line 1293
    goto :goto_515

    .line 1294
    :sswitch_50d
    const-string v4, "sampling_interval_for_batch_call_stats"

    .line 1295
    .line 1296
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1297
    .line 1298
    .line 1299
    move-result v4

    .line 1300
    if-eqz v4, :cond_c

    .line 1301
    .line 1302
    :goto_515
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1303
    .line 1304
    monitor-enter v4

    .line 1305
    :try_start_518
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1306
    .line 1307
    const/16 v6, 0xa

    .line 1308
    .line 1309
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1310
    .line 1311
    .line 1312
    move-result v6

    .line 1313
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1314
    .line 1315
    .line 1316
    monitor-exit v4

    .line 1317
    goto/16 :goto_c

    .line 1318
    .line 1319
    :catchall_526
    move-exception v0

    .line 1320
    monitor-exit v4
    :try_end_528
    .catchall {:try_start_518 .. :try_end_528} :catchall_526

    .line 1321
    throw v0

    .line 1322
    :sswitch_529
    const-string v4, "app_function_call_timeout_millis"

    .line 1323
    .line 1324
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1325
    .line 1326
    .line 1327
    move-result v4

    .line 1328
    if-eqz v4, :cond_c

    .line 1329
    .line 1330
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1331
    .line 1332
    monitor-enter v4

    .line 1333
    :try_start_534
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1334
    .line 1335
    const-wide/16 v6, 0x7530

    .line 1336
    .line 1337
    invoke-virtual {v1, v3, v6, v7}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    .line 1338
    .line 1339
    .line 1340
    move-result-wide v6

    .line 1341
    invoke-virtual {v5, v3, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 1342
    .line 1343
    .line 1344
    monitor-exit v4

    .line 1345
    goto/16 :goto_c

    .line 1346
    .line 1347
    :catchall_542
    move-exception v0

    .line 1348
    monitor-exit v4
    :try_end_544
    .catchall {:try_start_534 .. :try_end_544} :catchall_542

    .line 1349
    throw v0

    .line 1350
    :sswitch_545
    const-string v4, "min_time_optimize_threshold"

    .line 1351
    .line 1352
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1353
    .line 1354
    .line 1355
    move-result v4

    .line 1356
    if-eqz v4, :cond_c

    .line 1357
    .line 1358
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1359
    .line 1360
    monitor-enter v4

    .line 1361
    :try_start_550
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1362
    .line 1363
    const v6, 0xdbba00

    .line 1364
    .line 1365
    .line 1366
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1367
    .line 1368
    .line 1369
    move-result v6

    .line 1370
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1371
    .line 1372
    .line 1373
    monitor-exit v4

    .line 1374
    goto/16 :goto_c

    .line 1375
    .line 1376
    :catchall_55f
    move-exception v0

    .line 1377
    monitor-exit v4
    :try_end_561
    .catchall {:try_start_550 .. :try_end_561} :catchall_55f

    .line 1378
    throw v0

    .line 1379
    :sswitch_562
    const-string v4, "api_call_stats_limit"

    .line 1380
    .line 1381
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1382
    .line 1383
    .line 1384
    move-result v4

    .line 1385
    if-eqz v4, :cond_c

    .line 1386
    .line 1387
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1388
    .line 1389
    monitor-enter v4

    .line 1390
    :try_start_56d
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1391
    .line 1392
    const/16 v6, 0x32

    .line 1393
    .line 1394
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1395
    .line 1396
    .line 1397
    move-result v6

    .line 1398
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1399
    .line 1400
    .line 1401
    monitor-exit v4

    .line 1402
    goto/16 :goto_c

    .line 1403
    .line 1404
    :catchall_57b
    move-exception v0

    .line 1405
    monitor-exit v4
    :try_end_57d
    .catchall {:try_start_56d .. :try_end_57d} :catchall_57b

    .line 1406
    throw v0

    .line 1407
    :sswitch_57e
    const-string v4, "icing_document_store_namespace_id_fingerprint"

    .line 1408
    .line 1409
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1410
    .line 1411
    .line 1412
    move-result v4

    .line 1413
    if-eqz v4, :cond_c

    .line 1414
    .line 1415
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1416
    .line 1417
    monitor-enter v4

    .line 1418
    :try_start_589
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1419
    .line 1420
    const/4 v6, 0x0

    .line 1421
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    .line 1422
    .line 1423
    .line 1424
    move-result v6

    .line 1425
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1426
    .line 1427
    .line 1428
    monitor-exit v4

    .line 1429
    goto/16 :goto_c

    .line 1430
    .line 1431
    :catchall_596
    move-exception v0

    .line 1432
    monitor-exit v4
    :try_end_598
    .catchall {:try_start_589 .. :try_end_598} :catchall_596

    .line 1433
    throw v0

    .line 1434
    :sswitch_599
    const-string v4, "icing_max_token_length"

    .line 1435
    .line 1436
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1437
    .line 1438
    .line 1439
    move-result v4

    .line 1440
    if-eqz v4, :cond_c

    .line 1441
    .line 1442
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1443
    .line 1444
    monitor-enter v4

    .line 1445
    :try_start_5a4
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1446
    .line 1447
    const/16 v6, 0x1e

    .line 1448
    .line 1449
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1450
    .line 1451
    .line 1452
    move-result v6

    .line 1453
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1454
    .line 1455
    .line 1456
    monitor-exit v4

    .line 1457
    goto/16 :goto_c

    .line 1458
    .line 1459
    :catchall_5b2
    move-exception v0

    .line 1460
    monitor-exit v4
    :try_end_5b4
    .catchall {:try_start_5a4 .. :try_end_5b4} :catchall_5b2

    .line 1461
    throw v0

    .line 1462
    :sswitch_5b5
    const-string v4, "compression_threshold_bytes"

    .line 1463
    .line 1464
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1465
    .line 1466
    .line 1467
    move-result v4

    .line 1468
    if-eqz v4, :cond_c

    .line 1469
    .line 1470
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1471
    .line 1472
    monitor-enter v4

    .line 1473
    :try_start_5c0
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1474
    .line 1475
    const/16 v6, 0x258

    .line 1476
    .line 1477
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1478
    .line 1479
    .line 1480
    move-result v6

    .line 1481
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1482
    .line 1483
    .line 1484
    monitor-exit v4

    .line 1485
    goto/16 :goto_c

    .line 1486
    .line 1487
    :catchall_5ce
    move-exception v0

    .line 1488
    monitor-exit v4
    :try_end_5d0
    .catchall {:try_start_5c0 .. :try_end_5d0} :catchall_5ce

    .line 1489
    throw v0

    .line 1490
    :sswitch_5d1
    const-string v4, "limit_config_max_byte_limit_batch_put"

    .line 1491
    .line 1492
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1493
    .line 1494
    .line 1495
    move-result v4

    .line 1496
    if-eqz v4, :cond_c

    .line 1497
    .line 1498
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1499
    .line 1500
    monitor-enter v4

    .line 1501
    :try_start_5dc
    iget-object v6, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1502
    .line 1503
    invoke-virtual {v1, v3, v5}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1504
    .line 1505
    .line 1506
    move-result v5

    .line 1507
    invoke-virtual {v6, v3, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1508
    .line 1509
    .line 1510
    monitor-exit v4

    .line 1511
    goto/16 :goto_c

    .line 1512
    .line 1513
    :catchall_5e8
    move-exception v0

    .line 1514
    monitor-exit v4
    :try_end_5ea
    .catchall {:try_start_5dc .. :try_end_5ea} :catchall_5e8

    .line 1515
    throw v0

    .line 1516
    :sswitch_5eb
    const-string v4, "persist_delay"

    .line 1517
    .line 1518
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1519
    .line 1520
    .line 1521
    move-result v4

    .line 1522
    if-eqz v4, :cond_c

    .line 1523
    .line 1524
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1525
    .line 1526
    monitor-enter v4

    .line 1527
    :try_start_5f6
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1528
    .line 1529
    const-wide/32 v6, 0xea60

    .line 1530
    .line 1531
    .line 1532
    invoke-virtual {v1, v3, v6, v7}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    .line 1533
    .line 1534
    .line 1535
    move-result-wide v6

    .line 1536
    invoke-virtual {v5, v3, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 1537
    .line 1538
    .line 1539
    monitor-exit v4

    .line 1540
    goto/16 :goto_c

    .line 1541
    .line 1542
    :catchall_605
    move-exception v0

    .line 1543
    monitor-exit v4
    :try_end_607
    .catchall {:try_start_5f6 .. :try_end_607} :catchall_605

    .line 1544
    throw v0

    .line 1545
    :sswitch_608
    const-string v4, "icing_index_merge_size"

    .line 1546
    .line 1547
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1548
    .line 1549
    .line 1550
    move-result v4

    .line 1551
    if-eqz v4, :cond_c

    .line 1552
    .line 1553
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1554
    .line 1555
    monitor-enter v4

    .line 1556
    :try_start_613
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1557
    .line 1558
    const/high16 v6, 0x100000

    .line 1559
    .line 1560
    invoke-virtual {v1, v3, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    .line 1561
    .line 1562
    .line 1563
    move-result v6

    .line 1564
    invoke-virtual {v5, v3, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1565
    .line 1566
    .line 1567
    monitor-exit v4

    .line 1568
    goto/16 :goto_c

    .line 1569
    .line 1570
    :catchall_621
    move-exception v0

    .line 1571
    monitor-exit v4
    :try_end_623
    .catchall {:try_start_613 .. :try_end_623} :catchall_621

    .line 1572
    throw v0

    .line 1573
    :sswitch_624
    const-string v4, "orphan_blob_time_to_live_ms"

    .line 1574
    .line 1575
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1576
    .line 1577
    .line 1578
    move-result v4

    .line 1579
    if-eqz v4, :cond_c

    .line 1580
    .line 1581
    iget-object v4, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 1582
    .line 1583
    monitor-enter v4

    .line 1584
    :try_start_62f
    iget-object v5, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 1585
    .line 1586
    const-wide/32 v6, 0x240c8400

    .line 1587
    .line 1588
    .line 1589
    invoke-virtual {v1, v3, v6, v7}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    .line 1590
    .line 1591
    .line 1592
    move-result-wide v6

    .line 1593
    invoke-virtual {v5, v3, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 1594
    .line 1595
    .line 1596
    monitor-exit v4

    .line 1597
    goto/16 :goto_c

    .line 1598
    .line 1599
    :catchall_63e
    move-exception v0

    .line 1600
    monitor-exit v4
    :try_end_640
    .catchall {:try_start_62f .. :try_end_640} :catchall_63e

    .line 1601
    throw v0

    .line 1602
    :sswitch_641
    const-string v4, "build_property_existence_metadata_hits"

    .line 1603
    .line 1604
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1605
    .line 1606
    .line 1607
    goto/16 :goto_c

    .line 1608
    .line 1609
    :cond_648
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->updateDerivedClasses()V

    .line 1610
    .line 1611
    .line 1612
    return-void

    .line 1613
    :sswitch_data_64c
    .sparse-switch
        -0x7f6be5a6 -> :sswitch_641
        -0x7f6ab084 -> :sswitch_624
        -0x7d228bf4 -> :sswitch_608
        -0x7868d8a8 -> :sswitch_5eb
        -0x70ca065d -> :sswitch_5d1
        -0x6fcc1142 -> :sswitch_5b5
        -0x6c3e8e42 -> :sswitch_599
        -0x67d7e851 -> :sswitch_57e
        -0x674d64c1 -> :sswitch_562
        -0x5da04ab2 -> :sswitch_545
        -0x5d02d2a4 -> :sswitch_529
        -0x544a60c5 -> :sswitch_50d
        -0x5213b5e1 -> :sswitch_504
        -0x4b6182ff -> :sswitch_4ea
        -0x42422403 -> :sswitch_4d0
        -0x3d78707f -> :sswitch_4b6
        -0x3d673399 -> :sswitch_49b
        -0x38dc3c20 -> :sswitch_47f
        -0x377738cb -> :sswitch_464
        -0x26f4b553 -> :sswitch_447
        -0x256c33ab -> :sswitch_43d
        -0x180ffbb1 -> :sswitch_420
        -0x8c86baa -> :sswitch_3f4
        0x528ea27 -> :sswitch_3d8
        0x8734774 -> :sswitch_3bd
        0x995a6fe -> :sswitch_3a1
        0x110db6ac -> :sswitch_387
        0x1487e3da -> :sswitch_36d
        0x1ebd47f6 -> :sswitch_351
        0x1fe660e0 -> :sswitch_347
        0x20c521dd -> :sswitch_32b
        0x270ca89b -> :sswitch_30f
        0x27431d68 -> :sswitch_2f3
        0x2763603b -> :sswitch_2d6
        0x29ceca09 -> :sswitch_2bc
        0x2cf64a82 -> :sswitch_2a2
        0x2e55fa7b -> :sswitch_285
        0x2f3b2cc8 -> :sswitch_27b
        0x355bc8aa -> :sswitch_13c
        0x3918128f -> :sswitch_11f
        0x483e7bbf -> :sswitch_103
        0x4bddf343 -> :sswitch_f9
        0x4d482858 -> :sswitch_dc
        0x4d4f29cc -> :sswitch_d2
        0x4e8fa99e -> :sswitch_b8
        0x52a5c4a3 -> :sswitch_9c
        0x557914db -> :sswitch_7f
        0x5683a2e8 -> :sswitch_64
        0x6e4134e7 -> :sswitch_48
        0x718b00f6 -> :sswitch_2f
    .end sparse-switch
.end method

.method public final updateDerivedClasses()V
    .registers 8

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedRateLimitEnabled()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_48

    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 8
    .line 9
    monitor-enter v0

    .line 10
    :try_start_9
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 11
    .line 12
    const-string v2, "rate_limit_task_queue_total_capacity"

    .line 13
    .line 14
    const v3, 0x7fffffff

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    iget-object v2, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 22
    .line 23
    const-string v3, "rate_limit_task_queue_per_package_capacity_percentage"

    .line 24
    .line 25
    const/high16 v4, 0x3f800000    # 1.0f

    .line 26
    .line 27
    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    iget-object v3, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 32
    .line 33
    const-string v4, "rate_limit_api_costs"

    .line 34
    .line 35
    const-string v5, ""

    .line 36
    .line 37
    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    iget-object v4, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 42
    .line 43
    int-to-float v5, v1

    .line 44
    mul-float/2addr v5, v2

    .line 45
    float-to-int v5, v5

    .line 46
    iget v6, v4, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mTaskQueueTotalCapacity:I

    .line 47
    .line 48
    if-ne v1, v6, :cond_3d

    .line 49
    .line 50
    iget v6, v4, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mTaskQueuePerPackageCapacity:I

    .line 51
    .line 52
    if-ne v5, v6, :cond_3d

    .line 53
    .line 54
    iget-object v5, v4, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mApiCostsString:Ljava/lang/String;

    .line 55
    .line 56
    invoke-static {v3, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v5

    .line 60
    if-nez v5, :cond_41

    .line 61
    .line 62
    :cond_3d
    invoke-static {v1, v2, v3}, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->create(IFLjava/lang/String;)Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    :cond_41
    iput-object v4, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 67
    .line 68
    monitor-exit v0

    .line 69
    return-void

    .line 70
    :catchall_45
    move-exception p0

    .line 71
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_9 .. :try_end_47} :catchall_45

    .line 72
    throw p0

    .line 73
    :cond_48
    return-void
.end method
