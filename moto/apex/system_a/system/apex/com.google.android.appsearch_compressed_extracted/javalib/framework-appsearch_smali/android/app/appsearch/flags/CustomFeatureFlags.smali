.class public Landroid/app/appsearch/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Landroid/app/appsearch/flags/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/app/appsearch/flags/FeatureFlags;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mReadOnlyFlagsSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/function/BiPredicate;)V
    .registers 112
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/app/appsearch/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/HashSet;

    .line 7
    .line 8
    const-string v108, "com.android.appsearch.flags.enable_user_instance_futures"

    .line 9
    .line 10
    const-string v109, ""

    .line 11
    .line 12
    const-string v2, "com.android.appsearch.flags.always_set_enabled_by_default_to_true"

    .line 13
    .line 14
    const-string v3, "com.android.appsearch.flags.app_open_event_indexer_enabled"

    .line 15
    .line 16
    const-string v4, "com.android.appsearch.flags.app_open_event_indexer_enabled_v2"

    .line 17
    .line 18
    const-string v5, "com.android.appsearch.flags.app_open_event_indexer_stats_logging_enabled"

    .line 19
    .line 20
    const-string v6, "com.android.appsearch.flags.apps_indexer_enabled"

    .line 21
    .line 22
    const-string v7, "com.android.appsearch.flags.disable_action_package_removed_pruning"

    .line 23
    .line 24
    const-string v8, "com.android.appsearch.flags.enable_abstract_syntax_trees"

    .line 25
    .line 26
    const-string v9, "com.android.appsearch.flags.enable_additional_builder_copy_constructors"

    .line 27
    .line 28
    const-string v10, "com.android.appsearch.flags.enable_all_package_indexing_on_indexer_update"

    .line 29
    .line 30
    const-string v11, "com.android.appsearch.flags.enable_api_call_stats_tracking"

    .line 31
    .line 32
    const-string v12, "com.android.appsearch.flags.enable_app_function_agent_allowlist_check"

    .line 33
    .line 34
    const-string v13, "com.android.appsearch.flags.enable_app_function_service_permission_check"

    .line 35
    .line 36
    const-string v14, "com.android.appsearch.flags.enable_app_functions_schema_parser"

    .line 37
    .line 38
    const-string v15, "com.android.appsearch.flags.enable_app_open_events_indexer_check_prior_attempt"

    .line 39
    .line 40
    const-string v16, "com.android.appsearch.flags.enable_app_search_manage_blob_files"

    .line 41
    .line 42
    const-string v17, "com.android.appsearch.flags.enable_apps_indexer_check_prior_attempt"

    .line 43
    .line 44
    const-string v18, "com.android.appsearch.flags.enable_apps_indexer_incremental_put"

    .line 45
    .line 46
    const-string v19, "com.android.appsearch.flags.enable_apps_indexer_locale_change_full_update"

    .line 47
    .line 48
    const-string v20, "com.android.appsearch.flags.enable_apps_indexer_multilingual_names"

    .line 49
    .line 50
    const-string v21, "com.android.appsearch.flags.enable_apps_indexer_platform_logger"

    .line 51
    .line 52
    const-string v22, "com.android.appsearch.flags.enable_apps_indexer_use_first_resolve_info"

    .line 53
    .line 54
    const-string v23, "com.android.appsearch.flags.enable_batch_put"

    .line 55
    .line 56
    const-string v24, "com.android.appsearch.flags.enable_batch_put_visibility_documents"

    .line 57
    .line 58
    const-string v25, "com.android.appsearch.flags.enable_blob_store"

    .line 59
    .line 60
    const-string v26, "com.android.appsearch.flags.enable_calculate_time_since_last_attempted_optimize"

    .line 61
    .line 62
    const-string v27, "com.android.appsearch.flags.enable_check_contacts_indexer_delta_timestamps"

    .line 63
    .line 64
    const-string v28, "com.android.appsearch.flags.enable_check_contacts_indexer_update_job_params"

    .line 65
    .line 66
    const-string v29, "com.android.appsearch.flags.enable_close_appsearch_on_creation_failure"

    .line 67
    .line 68
    const-string v30, "com.android.appsearch.flags.enable_compression_mem_level_one"

    .line 69
    .line 70
    const-string v31, "com.android.appsearch.flags.enable_compression_threshold"

    .line 71
    .line 72
    const-string v32, "com.android.appsearch.flags.enable_contacts_index_first_middle_and_last_names"

    .line 73
    .line 74
    const-string v33, "com.android.appsearch.flags.enable_database_scoped_schema_operations"

    .line 75
    .line 76
    const-string v34, "com.android.appsearch.flags.enable_delayed_persist_to_disk"

    .line 77
    .line 78
    const-string v35, "com.android.appsearch.flags.enable_delete_propagation_rw"

    .line 79
    .line 80
    const-string v36, "com.android.appsearch.flags.enable_delete_propagation_type"

    .line 81
    .line 82
    const-string v37, "com.android.appsearch.flags.enable_directly_write_commit_remove_blob_response"

    .line 83
    .line 84
    const-string v38, "com.android.appsearch.flags.enable_document_limiter_replace_tracking"

    .line 85
    .line 86
    const-string v39, "com.android.appsearch.flags.enable_early_set_schema_exit"

    .line 87
    .line 88
    const-string v40, "com.android.appsearch.flags.enable_eigen_embedding_scoring"

    .line 89
    .line 90
    const-string v41, "com.android.appsearch.flags.enable_embed_query_optimization"

    .line 91
    .line 92
    const-string v42, "com.android.appsearch.flags.enable_embedding_iterator_v2"

    .line 93
    .line 94
    const-string v43, "com.android.appsearch.flags.enable_embedding_match_info"

    .line 95
    .line 96
    const-string v44, "com.android.appsearch.flags.enable_enterprise_empty_batch_result_fix"

    .line 97
    .line 98
    const-string v45, "com.android.appsearch.flags.enable_enterprise_global_search_session"

    .line 99
    .line 100
    const-string v46, "com.android.appsearch.flags.enable_five_min_persist_to_disk_delay"

    .line 101
    .line 102
    const-string v47, "com.android.appsearch.flags.enable_four_hour_min_time_optimize_threshold"

    .line 103
    .line 104
    const-string v48, "com.android.appsearch.flags.enable_generic_document_builder_hidden_methods"

    .line 105
    .line 106
    const-string v49, "com.android.appsearch.flags.enable_generic_document_copy_constructor"

    .line 107
    .line 108
    const-string v50, "com.android.appsearch.flags.enable_generic_document_over_ipc"

    .line 109
    .line 110
    const-string v51, "com.android.appsearch.flags.enable_get_parent_types_and_indexable_nested_properties"

    .line 111
    .line 112
    const-string v52, "com.android.appsearch.flags.enable_grouping_type_per_schema"

    .line 113
    .line 114
    const-string v53, "com.android.appsearch.flags.enable_higher_sampling_for_trunkfooders"

    .line 115
    .line 116
    const-string v54, "com.android.appsearch.flags.enable_indexer_force_update"

    .line 117
    .line 118
    const-string v55, "com.android.appsearch.flags.enable_indexer_run_on_ota_update"

    .line 119
    .line 120
    const-string v56, "com.android.appsearch.flags.enable_informational_ranking_expressions"

    .line 121
    .line 122
    const-string v57, "com.android.appsearch.flags.enable_initialization_retries_before_reset"

    .line 123
    .line 124
    const-string v58, "com.android.appsearch.flags.enable_isolated_storage"

    .line 125
    .line 126
    const-string v59, "com.android.appsearch.flags.enable_list_filter_has_property_function"

    .line 127
    .line 128
    const-string v60, "com.android.appsearch.flags.enable_list_filter_match_score_expression_function"

    .line 129
    .line 130
    const-string v61, "com.android.appsearch.flags.enable_marker_file_for_optimize"

    .line 131
    .line 132
    const-string v62, "com.android.appsearch.flags.enable_new_optimize_strategy_for_active_result_states"

    .line 133
    .line 134
    const-string v63, "com.android.appsearch.flags.enable_no_op_manual_persist"

    .line 135
    .line 136
    const-string v64, "com.android.appsearch.flags.enable_non_existent_qualified_id_join"

    .line 137
    .line 138
    const-string v65, "com.android.appsearch.flags.enable_optimize_improvements"

    .line 139
    .line 140
    const-string v66, "com.android.appsearch.flags.enable_passing_filter_to_children"

    .line 141
    .line 142
    const-string v67, "com.android.appsearch.flags.enable_private_compute_core_uid_access"

    .line 143
    .line 144
    const-string v68, "com.android.appsearch.flags.enable_proto_indexer_settings_storage"

    .line 145
    .line 146
    const-string v69, "com.android.appsearch.flags.enable_proto_log_new_header_format"

    .line 147
    .line 148
    const-string v70, "com.android.appsearch.flags.enable_put_documents_request_add_taken_actions"

    .line 149
    .line 150
    const-string v71, "com.android.appsearch.flags.enable_qualified_id_join_index_v3"

    .line 151
    .line 152
    const-string v72, "com.android.appsearch.flags.enable_recovery_proof_persistence"

    .line 153
    .line 154
    const-string v73, "com.android.appsearch.flags.enable_reduce_check_optimize_for_set_schema"

    .line 155
    .line 156
    const-string v74, "com.android.appsearch.flags.enable_release_backup_schema_file_if_overlay_present"

    .line 157
    .line 158
    const-string v75, "com.android.appsearch.flags.enable_remove_by_id_uses_query"

    .line 159
    .line 160
    const-string v76, "com.android.appsearch.flags.enable_remove_doc_count_batching_for_batch_put"

    .line 161
    .line 162
    const-string v77, "com.android.appsearch.flags.enable_repeated_field_joins"

    .line 163
    .line 164
    const-string v78, "com.android.appsearch.flags.enable_reset_visibility_store"

    .line 165
    .line 166
    const-string v79, "com.android.appsearch.flags.enable_result_aborted"

    .line 167
    .line 168
    const-string v80, "com.android.appsearch.flags.enable_result_already_exists"

    .line 169
    .line 170
    const-string v81, "com.android.appsearch.flags.enable_result_denied_and_result_rate_limited"

    .line 171
    .line 172
    const-string v82, "com.android.appsearch.flags.enable_result_unavailable"

    .line 173
    .line 174
    const-string v83, "com.android.appsearch.flags.enable_reusable_decompression_buffer"

    .line 175
    .line 176
    const-string v84, "com.android.appsearch.flags.enable_safe_parcelable_2"

    .line 177
    .line 178
    const-string v85, "com.android.appsearch.flags.enable_schedule_maintenance_job"

    .line 179
    .line 180
    const-string v86, "com.android.appsearch.flags.enable_schema_description"

    .line 181
    .line 182
    const-string v87, "com.android.appsearch.flags.enable_schema_embedding_property_config"

    .line 183
    .line 184
    const-string v88, "com.android.appsearch.flags.enable_schema_embedding_quantization"

    .line 185
    .line 186
    const-string v89, "com.android.appsearch.flags.enable_schema_migration_executor_dead_lock_fix"

    .line 187
    .line 188
    const-string v90, "com.android.appsearch.flags.enable_schema_type_id_optimization"

    .line 189
    .line 190
    const-string v91, "com.android.appsearch.flags.enable_schemas_wipeout_account_property_paths"

    .line 191
    .line 192
    const-string v92, "com.android.appsearch.flags.enable_scorable_property"

    .line 193
    .line 194
    const-string v93, "com.android.appsearch.flags.enable_search_result_parent_types"

    .line 195
    .line 196
    const-string v94, "com.android.appsearch.flags.enable_search_spec_filter_document_ids"

    .line 197
    .line 198
    const-string v95, "com.android.appsearch.flags.enable_search_spec_filter_properties"

    .line 199
    .line 200
    const-string v96, "com.android.appsearch.flags.enable_search_spec_search_string_parameters"

    .line 201
    .line 202
    const-string v97, "com.android.appsearch.flags.enable_search_spec_set_search_source_log_tag"

    .line 203
    .line 204
    const-string v98, "com.android.appsearch.flags.enable_separate_read_write_executors"

    .line 205
    .line 206
    const-string v99, "com.android.appsearch.flags.enable_set_publicly_visible_schema"

    .line 207
    .line 208
    const-string v100, "com.android.appsearch.flags.enable_set_schema_visible_to_configs"

    .line 209
    .line 210
    const-string v101, "com.android.appsearch.flags.enable_sharded_embedding_storage"

    .line 211
    .line 212
    const-string v102, "com.android.appsearch.flags.enable_skip_set_schema_type_equality_check"

    .line 213
    .line 214
    const-string v103, "com.android.appsearch.flags.enable_smaller_decompression_buffer_size"

    .line 215
    .line 216
    const-string v104, "com.android.appsearch.flags.enable_soft_index_restoration"

    .line 217
    .line 218
    const-string v105, "com.android.appsearch.flags.enable_strict_page_byte_size_limit"

    .line 219
    .line 220
    const-string v106, "com.android.appsearch.flags.enable_throttling_check_optimize_info"

    .line 221
    .line 222
    const-string v107, "com.android.appsearch.flags.enable_throw_exception_for_native_not_found_page_token"

    .line 223
    .line 224
    filled-new-array/range {v2 .. v109}, [Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v2

    .line 228
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 229
    .line 230
    .line 231
    move-result-object v2

    .line 232
    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 233
    .line 234
    .line 235
    iput-object v1, v0, Landroid/app/appsearch/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 236
    .line 237
    move-object/from16 v1, p1

    .line 238
    .line 239
    iput-object v1, v0, Landroid/app/appsearch/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 240
    .line 241
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 1

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method


# virtual methods
.method public blacklist alwaysSetEnabledByDefaultToTrue()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.always_set_enabled_by_default_to_true"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist appOpenEventIndexerEnabled()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.app_open_event_indexer_enabled"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist appOpenEventIndexerEnabledV2()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.app_open_event_indexer_enabled_v2"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist appOpenEventIndexerStatsLoggingEnabled()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.app_open_event_indexer_stats_logging_enabled"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist appsIndexerEnabled()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.apps_indexer_enabled"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist disableActionPackageRemovedPruning()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.disable_action_package_removed_pruning"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAbstractSyntaxTrees()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_abstract_syntax_trees"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAdditionalBuilderCopyConstructors()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_additional_builder_copy_constructors"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAllPackageIndexingOnIndexerUpdate()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_all_package_indexing_on_indexer_update"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableApiCallStatsTracking()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_api_call_stats_tracking"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppFunctionAgentAllowlistCheck()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_app_function_agent_allowlist_check"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppFunctionServicePermissionCheck()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_app_function_service_permission_check"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppFunctionsSchemaParser()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_app_functions_schema_parser"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppOpenEventsIndexerCheckPriorAttempt()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_app_open_events_indexer_check_prior_attempt"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppSearchManageBlobFiles()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_app_search_manage_blob_files"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppsIndexerCheckPriorAttempt()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_apps_indexer_check_prior_attempt"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppsIndexerIncrementalPut()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_apps_indexer_incremental_put"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppsIndexerLocaleChangeFullUpdate()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_apps_indexer_locale_change_full_update"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppsIndexerMultilingualNames()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_apps_indexer_multilingual_names"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppsIndexerPlatformLogger()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_apps_indexer_platform_logger"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableAppsIndexerUseFirstResolveInfo()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_apps_indexer_use_first_resolve_info"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableBatchPut()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_batch_put"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableBatchPutVisibilityDocuments()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_batch_put_visibility_documents"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableBlobStore()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_blob_store"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableCalculateTimeSinceLastAttemptedOptimize()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_calculate_time_since_last_attempted_optimize"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableCheckContactsIndexerDeltaTimestamps()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_check_contacts_indexer_delta_timestamps"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableCheckContactsIndexerUpdateJobParams()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_check_contacts_indexer_update_job_params"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableCloseAppsearchOnCreationFailure()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_close_appsearch_on_creation_failure"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableCompressionMemLevelOne()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_compression_mem_level_one"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableCompressionThreshold()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_compression_threshold"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableContactsIndexFirstMiddleAndLastNames()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_contacts_index_first_middle_and_last_names"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableDatabaseScopedSchemaOperations()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_database_scoped_schema_operations"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableDelayedPersistToDisk()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_delayed_persist_to_disk"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableDeletePropagationRw()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_delete_propagation_rw"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableDeletePropagationType()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_delete_propagation_type"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableDirectlyWriteCommitRemoveBlobResponse()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_directly_write_commit_remove_blob_response"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableDocumentLimiterReplaceTracking()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_document_limiter_replace_tracking"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableEarlySetSchemaExit()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_early_set_schema_exit"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableEigenEmbeddingScoring()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_eigen_embedding_scoring"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableEmbedQueryOptimization()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_embed_query_optimization"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableEmbeddingIteratorV2()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_embedding_iterator_v2"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableEmbeddingMatchInfo()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_embedding_match_info"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableEnterpriseEmptyBatchResultFix()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_enterprise_empty_batch_result_fix"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableEnterpriseGlobalSearchSession()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_enterprise_global_search_session"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableFiveMinPersistToDiskDelay()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_five_min_persist_to_disk_delay"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableFourHourMinTimeOptimizeThreshold()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_four_hour_min_time_optimize_threshold"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableGenericDocumentBuilderHiddenMethods()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_generic_document_builder_hidden_methods"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableGenericDocumentCopyConstructor()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_generic_document_copy_constructor"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableGenericDocumentOverIpc()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_generic_document_over_ipc"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableGetParentTypesAndIndexableNestedProperties()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_get_parent_types_and_indexable_nested_properties"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableGroupingTypePerSchema()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_grouping_type_per_schema"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableHigherSamplingForTrunkfooders()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_higher_sampling_for_trunkfooders"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableIndexerForceUpdate()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_indexer_force_update"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableIndexerRunOnOtaUpdate()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_indexer_run_on_ota_update"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableInformationalRankingExpressions()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_informational_ranking_expressions"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableInitializationRetriesBeforeReset()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_initialization_retries_before_reset"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableIsolatedStorage()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_isolated_storage"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableListFilterHasPropertyFunction()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_list_filter_has_property_function"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableListFilterMatchScoreExpressionFunction()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_list_filter_match_score_expression_function"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableMarkerFileForOptimize()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_marker_file_for_optimize"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableNewOptimizeStrategyForActiveResultStates()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_new_optimize_strategy_for_active_result_states"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableNoOpManualPersist()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_no_op_manual_persist"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableNonExistentQualifiedIdJoin()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_non_existent_qualified_id_join"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableOptimizeImprovements()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_optimize_improvements"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enablePassingFilterToChildren()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_passing_filter_to_children"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enablePrivateComputeCoreUidAccess()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_private_compute_core_uid_access"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableProtoIndexerSettingsStorage()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_proto_indexer_settings_storage"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableProtoLogNewHeaderFormat()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_proto_log_new_header_format"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enablePutDocumentsRequestAddTakenActions()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_put_documents_request_add_taken_actions"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableQualifiedIdJoinIndexV3()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_qualified_id_join_index_v3"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableRecoveryProofPersistence()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_recovery_proof_persistence"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableReduceCheckOptimizeForSetSchema()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_reduce_check_optimize_for_set_schema"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableReleaseBackupSchemaFileIfOverlayPresent()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_release_backup_schema_file_if_overlay_present"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableRemoveByIdUsesQuery()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_remove_by_id_uses_query"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableRemoveDocCountBatchingForBatchPut()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_remove_doc_count_batching_for_batch_put"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableRepeatedFieldJoins()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_repeated_field_joins"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableResetVisibilityStore()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_reset_visibility_store"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableResultAborted()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_result_aborted"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableResultAlreadyExists()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_result_already_exists"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableResultDeniedAndResultRateLimited()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_result_denied_and_result_rate_limited"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableResultUnavailable()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_result_unavailable"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableReusableDecompressionBuffer()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_reusable_decompression_buffer"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSafeParcelable2()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_safe_parcelable_2"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableScheduleMaintenanceJob()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_schedule_maintenance_job"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSchemaDescription()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_schema_description"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSchemaEmbeddingPropertyConfig()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_schema_embedding_property_config"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSchemaEmbeddingQuantization()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_schema_embedding_quantization"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSchemaMigrationExecutorDeadLockFix()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_schema_migration_executor_dead_lock_fix"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSchemaTypeIdOptimization()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_schema_type_id_optimization"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSchemasWipeoutAccountPropertyPaths()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_schemas_wipeout_account_property_paths"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableScorableProperty()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_scorable_property"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSearchResultParentTypes()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_search_result_parent_types"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSearchSpecFilterDocumentIds()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_search_spec_filter_document_ids"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSearchSpecFilterProperties()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_search_spec_filter_properties"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSearchSpecSearchStringParameters()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_search_spec_search_string_parameters"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSearchSpecSetSearchSourceLogTag()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_search_spec_set_search_source_log_tag"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSeparateReadWriteExecutors()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_separate_read_write_executors"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSetPubliclyVisibleSchema()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_set_publicly_visible_schema"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSetSchemaVisibleToConfigs()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_set_schema_visible_to_configs"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableShardedEmbeddingStorage()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_sharded_embedding_storage"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSkipSetSchemaTypeEqualityCheck()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_skip_set_schema_type_equality_check"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSmallerDecompressionBufferSize()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_smaller_decompression_buffer_size"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableSoftIndexRestoration()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_soft_index_restoration"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableStrictPageByteSizeLimit()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_strict_page_byte_size_limit"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableThrottlingCheckOptimizeInfo()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_throttling_check_optimize_info"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableThrowExceptionForNativeNotFoundPageToken()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_throw_exception_for_native_not_found_page_token"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist enableUserInstanceFutures()Z
    .registers 3

    .line 1
    new-instance v0, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/app/appsearch/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "com.android.appsearch.flags.enable_user_instance_futures"

    .line 8
    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/app/appsearch/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 109
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    const-string v106, "com.android.appsearch.flags.enable_throw_exception_for_native_not_found_page_token"

    const-string v107, "com.android.appsearch.flags.enable_user_instance_futures"

    const-string v1, "com.android.appsearch.flags.always_set_enabled_by_default_to_true"

    const-string v2, "com.android.appsearch.flags.app_open_event_indexer_enabled"

    const-string v3, "com.android.appsearch.flags.app_open_event_indexer_enabled_v2"

    const-string v4, "com.android.appsearch.flags.app_open_event_indexer_stats_logging_enabled"

    const-string v5, "com.android.appsearch.flags.apps_indexer_enabled"

    const-string v6, "com.android.appsearch.flags.disable_action_package_removed_pruning"

    const-string v7, "com.android.appsearch.flags.enable_abstract_syntax_trees"

    const-string v8, "com.android.appsearch.flags.enable_additional_builder_copy_constructors"

    const-string v9, "com.android.appsearch.flags.enable_all_package_indexing_on_indexer_update"

    const-string v10, "com.android.appsearch.flags.enable_api_call_stats_tracking"

    const-string v11, "com.android.appsearch.flags.enable_app_function_agent_allowlist_check"

    const-string v12, "com.android.appsearch.flags.enable_app_function_service_permission_check"

    const-string v13, "com.android.appsearch.flags.enable_app_functions_schema_parser"

    const-string v14, "com.android.appsearch.flags.enable_app_open_events_indexer_check_prior_attempt"

    const-string v15, "com.android.appsearch.flags.enable_app_search_manage_blob_files"

    const-string v16, "com.android.appsearch.flags.enable_apps_indexer_check_prior_attempt"

    const-string v17, "com.android.appsearch.flags.enable_apps_indexer_incremental_put"

    const-string v18, "com.android.appsearch.flags.enable_apps_indexer_locale_change_full_update"

    const-string v19, "com.android.appsearch.flags.enable_apps_indexer_multilingual_names"

    const-string v20, "com.android.appsearch.flags.enable_apps_indexer_platform_logger"

    const-string v21, "com.android.appsearch.flags.enable_apps_indexer_use_first_resolve_info"

    const-string v22, "com.android.appsearch.flags.enable_batch_put"

    const-string v23, "com.android.appsearch.flags.enable_batch_put_visibility_documents"

    const-string v24, "com.android.appsearch.flags.enable_blob_store"

    const-string v25, "com.android.appsearch.flags.enable_calculate_time_since_last_attempted_optimize"

    const-string v26, "com.android.appsearch.flags.enable_check_contacts_indexer_delta_timestamps"

    const-string v27, "com.android.appsearch.flags.enable_check_contacts_indexer_update_job_params"

    const-string v28, "com.android.appsearch.flags.enable_close_appsearch_on_creation_failure"

    const-string v29, "com.android.appsearch.flags.enable_compression_mem_level_one"

    const-string v30, "com.android.appsearch.flags.enable_compression_threshold"

    const-string v31, "com.android.appsearch.flags.enable_contacts_index_first_middle_and_last_names"

    const-string v32, "com.android.appsearch.flags.enable_database_scoped_schema_operations"

    const-string v33, "com.android.appsearch.flags.enable_delayed_persist_to_disk"

    const-string v34, "com.android.appsearch.flags.enable_delete_propagation_rw"

    const-string v35, "com.android.appsearch.flags.enable_delete_propagation_type"

    const-string v36, "com.android.appsearch.flags.enable_directly_write_commit_remove_blob_response"

    const-string v37, "com.android.appsearch.flags.enable_document_limiter_replace_tracking"

    const-string v38, "com.android.appsearch.flags.enable_early_set_schema_exit"

    const-string v39, "com.android.appsearch.flags.enable_eigen_embedding_scoring"

    const-string v40, "com.android.appsearch.flags.enable_embed_query_optimization"

    const-string v41, "com.android.appsearch.flags.enable_embedding_iterator_v2"

    const-string v42, "com.android.appsearch.flags.enable_embedding_match_info"

    const-string v43, "com.android.appsearch.flags.enable_enterprise_empty_batch_result_fix"

    const-string v44, "com.android.appsearch.flags.enable_enterprise_global_search_session"

    const-string v45, "com.android.appsearch.flags.enable_five_min_persist_to_disk_delay"

    const-string v46, "com.android.appsearch.flags.enable_four_hour_min_time_optimize_threshold"

    const-string v47, "com.android.appsearch.flags.enable_generic_document_builder_hidden_methods"

    const-string v48, "com.android.appsearch.flags.enable_generic_document_copy_constructor"

    const-string v49, "com.android.appsearch.flags.enable_generic_document_over_ipc"

    const-string v50, "com.android.appsearch.flags.enable_get_parent_types_and_indexable_nested_properties"

    const-string v51, "com.android.appsearch.flags.enable_grouping_type_per_schema"

    const-string v52, "com.android.appsearch.flags.enable_higher_sampling_for_trunkfooders"

    const-string v53, "com.android.appsearch.flags.enable_indexer_force_update"

    const-string v54, "com.android.appsearch.flags.enable_indexer_run_on_ota_update"

    const-string v55, "com.android.appsearch.flags.enable_informational_ranking_expressions"

    const-string v56, "com.android.appsearch.flags.enable_initialization_retries_before_reset"

    const-string v57, "com.android.appsearch.flags.enable_isolated_storage"

    const-string v58, "com.android.appsearch.flags.enable_list_filter_has_property_function"

    const-string v59, "com.android.appsearch.flags.enable_list_filter_match_score_expression_function"

    const-string v60, "com.android.appsearch.flags.enable_marker_file_for_optimize"

    const-string v61, "com.android.appsearch.flags.enable_new_optimize_strategy_for_active_result_states"

    const-string v62, "com.android.appsearch.flags.enable_no_op_manual_persist"

    const-string v63, "com.android.appsearch.flags.enable_non_existent_qualified_id_join"

    const-string v64, "com.android.appsearch.flags.enable_optimize_improvements"

    const-string v65, "com.android.appsearch.flags.enable_passing_filter_to_children"

    const-string v66, "com.android.appsearch.flags.enable_private_compute_core_uid_access"

    const-string v67, "com.android.appsearch.flags.enable_proto_indexer_settings_storage"

    const-string v68, "com.android.appsearch.flags.enable_proto_log_new_header_format"

    const-string v69, "com.android.appsearch.flags.enable_put_documents_request_add_taken_actions"

    const-string v70, "com.android.appsearch.flags.enable_qualified_id_join_index_v3"

    const-string v71, "com.android.appsearch.flags.enable_recovery_proof_persistence"

    const-string v72, "com.android.appsearch.flags.enable_reduce_check_optimize_for_set_schema"

    const-string v73, "com.android.appsearch.flags.enable_release_backup_schema_file_if_overlay_present"

    const-string v74, "com.android.appsearch.flags.enable_remove_by_id_uses_query"

    const-string v75, "com.android.appsearch.flags.enable_remove_doc_count_batching_for_batch_put"

    const-string v76, "com.android.appsearch.flags.enable_repeated_field_joins"

    const-string v77, "com.android.appsearch.flags.enable_reset_visibility_store"

    const-string v78, "com.android.appsearch.flags.enable_result_aborted"

    const-string v79, "com.android.appsearch.flags.enable_result_already_exists"

    const-string v80, "com.android.appsearch.flags.enable_result_denied_and_result_rate_limited"

    const-string v81, "com.android.appsearch.flags.enable_result_unavailable"

    const-string v82, "com.android.appsearch.flags.enable_reusable_decompression_buffer"

    const-string v83, "com.android.appsearch.flags.enable_safe_parcelable_2"

    const-string v84, "com.android.appsearch.flags.enable_schedule_maintenance_job"

    const-string v85, "com.android.appsearch.flags.enable_schema_description"

    const-string v86, "com.android.appsearch.flags.enable_schema_embedding_property_config"

    const-string v87, "com.android.appsearch.flags.enable_schema_embedding_quantization"

    const-string v88, "com.android.appsearch.flags.enable_schema_migration_executor_dead_lock_fix"

    const-string v89, "com.android.appsearch.flags.enable_schema_type_id_optimization"

    const-string v90, "com.android.appsearch.flags.enable_schemas_wipeout_account_property_paths"

    const-string v91, "com.android.appsearch.flags.enable_scorable_property"

    const-string v92, "com.android.appsearch.flags.enable_search_result_parent_types"

    const-string v93, "com.android.appsearch.flags.enable_search_spec_filter_document_ids"

    const-string v94, "com.android.appsearch.flags.enable_search_spec_filter_properties"

    const-string v95, "com.android.appsearch.flags.enable_search_spec_search_string_parameters"

    const-string v96, "com.android.appsearch.flags.enable_search_spec_set_search_source_log_tag"

    const-string v97, "com.android.appsearch.flags.enable_separate_read_write_executors"

    const-string v98, "com.android.appsearch.flags.enable_set_publicly_visible_schema"

    const-string v99, "com.android.appsearch.flags.enable_set_schema_visible_to_configs"

    const-string v100, "com.android.appsearch.flags.enable_sharded_embedding_storage"

    const-string v101, "com.android.appsearch.flags.enable_skip_set_schema_type_equality_check"

    const-string v102, "com.android.appsearch.flags.enable_smaller_decompression_buffer_size"

    const-string v103, "com.android.appsearch.flags.enable_soft_index_restoration"

    const-string v104, "com.android.appsearch.flags.enable_strict_page_byte_size_limit"

    const-string v105, "com.android.appsearch.flags.enable_throttling_check_optimize_info"

    filled-new-array/range {v1 .. v107}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/app/appsearch/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 2

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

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
