.class public Lcom/android/healthfitness/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Lcom/android/healthfitness/flags/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/healthfitness/flags/FeatureFlags;",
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
    .registers 68
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/healthfitness/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 15
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Lcom/android/healthfitness/flags/FeatureFlags;>;>;"
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 544
    new-instance v1, Ljava/util/HashSet;

    const-string v64, "com.android.healthfitness.flags.write_ahead_logging_db"

    const-string v65, ""

    const-string v2, "com.android.healthfitness.flags.activity_intensity"

    const-string v3, "com.android.healthfitness.flags.alcohol_consumption"

    const-string v4, "com.android.healthfitness.flags.alcohol_consumption_db"

    const-string v5, "com.android.healthfitness.flags.alcohol_consumption_db_changes"

    const-string v6, "com.android.healthfitness.flags.cloud_backup_and_restore"

    const-string v7, "com.android.healthfitness.flags.cloud_backup_and_restore_hc_ui"

    const-string v8, "com.android.healthfitness.flags.cloud_backup_and_restore_intent_api"

    const-string v9, "com.android.healthfitness.flags.cycle_phases_db"

    const-string v10, "com.android.healthfitness.flags.cycle_phases_flag"

    const-string v11, "com.android.healthfitness.flags.ddp_debug_util"

    const-string v12, "com.android.healthfitness.flags.deprecate_exercise_session_type_guided_breathing"

    const-string v13, "com.android.healthfitness.flags.development_database_rw"

    const-string v14, "com.android.healthfitness.flags.device_data_providers_api"

    const-string v15, "com.android.healthfitness.flags.device_data_providers_db"

    const-string v16, "com.android.healthfitness.flags.device_data_providers_ui_matchmaking_screen"

    const-string v17, "com.android.healthfitness.flags.device_resource"

    const-string v18, "com.android.healthfitness.flags.exercise_segment_improvements"

    const-string v19, "com.android.healthfitness.flags.export_import"

    const-string v20, "com.android.healthfitness.flags.export_import_fast_follow"

    const-string v21, "com.android.healthfitness.flags.export_import_nice_to_have"

    const-string v22, "com.android.healthfitness.flags.extend_export_import_telemetry"

    const-string v23, "com.android.healthfitness.flags.fix_change_log_when_insert_with_same_timestamps"

    const-string v24, "com.android.healthfitness.flags.health_connect_mappings"

    const-string v25, "com.android.healthfitness.flags.health_connect_mappings_follow_up"

    const-string v26, "com.android.healthfitness.flags.immediate_export"

    const-string v27, "com.android.healthfitness.flags.latency_metrics_flag"

    const-string v28, "com.android.healthfitness.flags.launch_onboarding_activity"

    const-string v29, "com.android.healthfitness.flags.logcat_censor_iae"

    const-string v30, "com.android.healthfitness.flags.matchmaking"

    const-string v31, "com.android.healthfitness.flags.matchmaking_counter"

    const-string v32, "com.android.healthfitness.flags.matchmaking_opt_out"

    const-string v33, "com.android.healthfitness.flags.matchmaking_ui"

    const-string v34, "com.android.healthfitness.flags.mindfulness"

    const-string v35, "com.android.healthfitness.flags.mindfulness_aggregation"

    const-string v36, "com.android.healthfitness.flags.new_device_types"

    const-string v37, "com.android.healthfitness.flags.new_home_screen"

    const-string v38, "com.android.healthfitness.flags.onboarding"

    const-string v39, "com.android.healthfitness.flags.permission_request_bottom_sheet"

    const-string v40, "com.android.healthfitness.flags.permissions_grouping_fitness_app_screen"

    const-string v41, "com.android.healthfitness.flags.permissions_grouping_settings_fitness_app_screen"

    const-string v42, "com.android.healthfitness.flags.permissions_grouping_ui"

    const-string v43, "com.android.healthfitness.flags.personal_health_record"

    const-string v44, "com.android.healthfitness.flags.personal_health_record_enable_export_import"

    const-string v45, "com.android.healthfitness.flags.personal_health_record_entries_screen"

    const-string v46, "com.android.healthfitness.flags.phr_allow_nulls_in_primitive_value_arrays"

    const-string v47, "com.android.healthfitness.flags.phr_change_logs"

    const-string v48, "com.android.healthfitness.flags.phr_fhir_complex_type_validation"

    const-string v49, "com.android.healthfitness.flags.phr_fhir_extension_validation"

    const-string v50, "com.android.healthfitness.flags.phr_fhir_primitive_type_validation"

    const-string v51, "com.android.healthfitness.flags.phr_fhir_resource_validator_use_weak_reference"

    const-string v52, "com.android.healthfitness.flags.phr_fhir_validation_disallow_empty_objects_arrays"

    const-string v53, "com.android.healthfitness.flags.phr_read_medical_resources_fix_query_limit"

    const-string v54, "com.android.healthfitness.flags.phr_xhtml_validation"

    const-string v55, "com.android.healthfitness.flags.reduce_parcel_marshalling_copies"

    const-string v56, "com.android.healthfitness.flags.refactor_aggregations"

    const-string v57, "com.android.healthfitness.flags.sample_time_ordering"

    const-string v58, "com.android.healthfitness.flags.smoking"

    const-string v59, "com.android.healthfitness.flags.smoking_db"

    const-string v60, "com.android.healthfitness.flags.step_tracking_enabled"

    const-string v61, "com.android.healthfitness.flags.step_tracking_enabled_db"

    const-string v62, "com.android.healthfitness.flags.symptoms"

    const-string v63, "com.android.healthfitness.flags.symptoms_db"

    filled-new-array/range {v2 .. v65}, [Ljava/lang/String;

    move-result-object v2

    .line 545
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lcom/android/healthfitness/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 16
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/android/healthfitness/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 17
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2

    .line 469
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public blacklist activityIntensity()Z
    .registers 3

    .line 21
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;-><init>()V

    const-string v1, "com.android.healthfitness.flags.activity_intensity"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist alcoholConsumption()Z
    .registers 3

    .line 28
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;-><init>()V

    const-string v1, "com.android.healthfitness.flags.alcohol_consumption"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist alcoholConsumptionDb()Z
    .registers 3

    .line 35
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;-><init>()V

    const-string v1, "com.android.healthfitness.flags.alcohol_consumption_db"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist alcoholConsumptionDbChanges()Z
    .registers 3

    .line 42
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;-><init>()V

    const-string v1, "com.android.healthfitness.flags.alcohol_consumption_db_changes"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist cloudBackupAndRestore()Z
    .registers 3

    .line 49
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "com.android.healthfitness.flags.cloud_backup_and_restore"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist cloudBackupAndRestoreHcUi()Z
    .registers 3

    .line 56
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;-><init>()V

    const-string v1, "com.android.healthfitness.flags.cloud_backup_and_restore_hc_ui"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist cloudBackupAndRestoreIntentApi()Z
    .registers 3

    .line 63
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;-><init>()V

    const-string v1, "com.android.healthfitness.flags.cloud_backup_and_restore_intent_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist cyclePhasesDb()Z
    .registers 3

    .line 70
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;-><init>()V

    const-string v1, "com.android.healthfitness.flags.cycle_phases_db"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist cyclePhasesFlag()Z
    .registers 3

    .line 77
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;-><init>()V

    const-string v1, "com.android.healthfitness.flags.cycle_phases_flag"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist ddpDebugUtil()Z
    .registers 3

    .line 84
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "com.android.healthfitness.flags.ddp_debug_util"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist deprecateExerciseSessionTypeGuidedBreathing()Z
    .registers 3

    .line 91
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;-><init>()V

    const-string v1, "com.android.healthfitness.flags.deprecate_exercise_session_type_guided_breathing"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist developmentDatabaseRw()Z
    .registers 3

    .line 98
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;-><init>()V

    const-string v1, "com.android.healthfitness.flags.development_database_rw"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist deviceDataProvidersApi()Z
    .registers 3

    .line 105
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "com.android.healthfitness.flags.device_data_providers_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist deviceDataProvidersDb()Z
    .registers 3

    .line 112
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;-><init>()V

    const-string v1, "com.android.healthfitness.flags.device_data_providers_db"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist deviceDataProvidersUiMatchmakingScreen()Z
    .registers 3

    .line 119
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;-><init>()V

    const-string v1, "com.android.healthfitness.flags.device_data_providers_ui_matchmaking_screen"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist deviceResource()Z
    .registers 3

    .line 126
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;-><init>()V

    const-string v1, "com.android.healthfitness.flags.device_resource"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist exerciseSegmentImprovements()Z
    .registers 3

    .line 133
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "com.android.healthfitness.flags.exercise_segment_improvements"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist exportImport()Z
    .registers 3

    .line 140
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;-><init>()V

    const-string v1, "com.android.healthfitness.flags.export_import"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist exportImportFastFollow()Z
    .registers 3

    .line 147
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;-><init>()V

    const-string v1, "com.android.healthfitness.flags.export_import_fast_follow"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist exportImportNiceToHave()Z
    .registers 3

    .line 154
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;-><init>()V

    const-string v1, "com.android.healthfitness.flags.export_import_nice_to_have"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist extendExportImportTelemetry()Z
    .registers 3

    .line 161
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;-><init>()V

    const-string v1, "com.android.healthfitness.flags.extend_export_import_telemetry"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fixChangeLogWhenInsertWithSameTimestamps()Z
    .registers 3

    .line 168
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;-><init>()V

    const-string v1, "com.android.healthfitness.flags.fix_change_log_when_insert_with_same_timestamps"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 65
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 477
    const-string v62, "com.android.healthfitness.flags.symptoms_db"

    const-string v63, "com.android.healthfitness.flags.write_ahead_logging_db"

    const-string v1, "com.android.healthfitness.flags.activity_intensity"

    const-string v2, "com.android.healthfitness.flags.alcohol_consumption"

    const-string v3, "com.android.healthfitness.flags.alcohol_consumption_db"

    const-string v4, "com.android.healthfitness.flags.alcohol_consumption_db_changes"

    const-string v5, "com.android.healthfitness.flags.cloud_backup_and_restore"

    const-string v6, "com.android.healthfitness.flags.cloud_backup_and_restore_hc_ui"

    const-string v7, "com.android.healthfitness.flags.cloud_backup_and_restore_intent_api"

    const-string v8, "com.android.healthfitness.flags.cycle_phases_db"

    const-string v9, "com.android.healthfitness.flags.cycle_phases_flag"

    const-string v10, "com.android.healthfitness.flags.ddp_debug_util"

    const-string v11, "com.android.healthfitness.flags.deprecate_exercise_session_type_guided_breathing"

    const-string v12, "com.android.healthfitness.flags.development_database_rw"

    const-string v13, "com.android.healthfitness.flags.device_data_providers_api"

    const-string v14, "com.android.healthfitness.flags.device_data_providers_db"

    const-string v15, "com.android.healthfitness.flags.device_data_providers_ui_matchmaking_screen"

    const-string v16, "com.android.healthfitness.flags.device_resource"

    const-string v17, "com.android.healthfitness.flags.exercise_segment_improvements"

    const-string v18, "com.android.healthfitness.flags.export_import"

    const-string v19, "com.android.healthfitness.flags.export_import_fast_follow"

    const-string v20, "com.android.healthfitness.flags.export_import_nice_to_have"

    const-string v21, "com.android.healthfitness.flags.extend_export_import_telemetry"

    const-string v22, "com.android.healthfitness.flags.fix_change_log_when_insert_with_same_timestamps"

    const-string v23, "com.android.healthfitness.flags.health_connect_mappings"

    const-string v24, "com.android.healthfitness.flags.health_connect_mappings_follow_up"

    const-string v25, "com.android.healthfitness.flags.immediate_export"

    const-string v26, "com.android.healthfitness.flags.latency_metrics_flag"

    const-string v27, "com.android.healthfitness.flags.launch_onboarding_activity"

    const-string v28, "com.android.healthfitness.flags.logcat_censor_iae"

    const-string v29, "com.android.healthfitness.flags.matchmaking"

    const-string v30, "com.android.healthfitness.flags.matchmaking_counter"

    const-string v31, "com.android.healthfitness.flags.matchmaking_opt_out"

    const-string v32, "com.android.healthfitness.flags.matchmaking_ui"

    const-string v33, "com.android.healthfitness.flags.mindfulness"

    const-string v34, "com.android.healthfitness.flags.mindfulness_aggregation"

    const-string v35, "com.android.healthfitness.flags.new_device_types"

    const-string v36, "com.android.healthfitness.flags.new_home_screen"

    const-string v37, "com.android.healthfitness.flags.onboarding"

    const-string v38, "com.android.healthfitness.flags.permission_request_bottom_sheet"

    const-string v39, "com.android.healthfitness.flags.permissions_grouping_fitness_app_screen"

    const-string v40, "com.android.healthfitness.flags.permissions_grouping_settings_fitness_app_screen"

    const-string v41, "com.android.healthfitness.flags.permissions_grouping_ui"

    const-string v42, "com.android.healthfitness.flags.personal_health_record"

    const-string v43, "com.android.healthfitness.flags.personal_health_record_enable_export_import"

    const-string v44, "com.android.healthfitness.flags.personal_health_record_entries_screen"

    const-string v45, "com.android.healthfitness.flags.phr_allow_nulls_in_primitive_value_arrays"

    const-string v46, "com.android.healthfitness.flags.phr_change_logs"

    const-string v47, "com.android.healthfitness.flags.phr_fhir_complex_type_validation"

    const-string v48, "com.android.healthfitness.flags.phr_fhir_extension_validation"

    const-string v49, "com.android.healthfitness.flags.phr_fhir_primitive_type_validation"

    const-string v50, "com.android.healthfitness.flags.phr_fhir_resource_validator_use_weak_reference"

    const-string v51, "com.android.healthfitness.flags.phr_fhir_validation_disallow_empty_objects_arrays"

    const-string v52, "com.android.healthfitness.flags.phr_read_medical_resources_fix_query_limit"

    const-string v53, "com.android.healthfitness.flags.phr_xhtml_validation"

    const-string v54, "com.android.healthfitness.flags.reduce_parcel_marshalling_copies"

    const-string v55, "com.android.healthfitness.flags.refactor_aggregations"

    const-string v56, "com.android.healthfitness.flags.sample_time_ordering"

    const-string v57, "com.android.healthfitness.flags.smoking"

    const-string v58, "com.android.healthfitness.flags.smoking_db"

    const-string v59, "com.android.healthfitness.flags.step_tracking_enabled"

    const-string v60, "com.android.healthfitness.flags.step_tracking_enabled_db"

    const-string v61, "com.android.healthfitness.flags.symptoms"

    filled-new-array/range {v1 .. v63}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z
    .registers 4
    .param p1, "flagName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/healthfitness/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 473
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/healthfitness/flags/FeatureFlags;>;"
    iget-object v0, p0, Lcom/android/healthfitness/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist healthConnectMappings()Z
    .registers 3

    .line 175
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "com.android.healthfitness.flags.health_connect_mappings"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist healthConnectMappingsFollowUp()Z
    .registers 3

    .line 182
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;-><init>()V

    const-string v1, "com.android.healthfitness.flags.health_connect_mappings_follow_up"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist immediateExport()Z
    .registers 3

    .line 189
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "com.android.healthfitness.flags.immediate_export"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 460
    iget-object v0, p0, Lcom/android/healthfitness/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 461
    invoke-direct {p0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->isOptimizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 462
    const/4 v0, 0x1

    return v0

    .line 464
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist latencyMetricsFlag()Z
    .registers 3

    .line 196
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;-><init>()V

    const-string v1, "com.android.healthfitness.flags.latency_metrics_flag"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist launchOnboardingActivity()Z
    .registers 3

    .line 203
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "com.android.healthfitness.flags.launch_onboarding_activity"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist logcatCensorIae()Z
    .registers 3

    .line 210
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "com.android.healthfitness.flags.logcat_censor_iae"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist matchmaking()Z
    .registers 3

    .line 217
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "com.android.healthfitness.flags.matchmaking"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist matchmakingCounter()Z
    .registers 3

    .line 224
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;-><init>()V

    const-string v1, "com.android.healthfitness.flags.matchmaking_counter"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist matchmakingOptOut()Z
    .registers 3

    .line 231
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;-><init>()V

    const-string v1, "com.android.healthfitness.flags.matchmaking_opt_out"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist matchmakingUi()Z
    .registers 3

    .line 238
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;-><init>()V

    const-string v1, "com.android.healthfitness.flags.matchmaking_ui"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist mindfulness()Z
    .registers 3

    .line 245
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;-><init>()V

    const-string v1, "com.android.healthfitness.flags.mindfulness"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist mindfulnessAggregation()Z
    .registers 3

    .line 252
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;-><init>()V

    const-string v1, "com.android.healthfitness.flags.mindfulness_aggregation"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist newDeviceTypes()Z
    .registers 3

    .line 259
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;-><init>()V

    const-string v1, "com.android.healthfitness.flags.new_device_types"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist newHomeScreen()Z
    .registers 3

    .line 266
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "com.android.healthfitness.flags.new_home_screen"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist onboarding()Z
    .registers 3

    .line 273
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "com.android.healthfitness.flags.onboarding"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist permissionRequestBottomSheet()Z
    .registers 3

    .line 280
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;-><init>()V

    const-string v1, "com.android.healthfitness.flags.permission_request_bottom_sheet"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist permissionsGroupingFitnessAppScreen()Z
    .registers 3

    .line 287
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "com.android.healthfitness.flags.permissions_grouping_fitness_app_screen"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist permissionsGroupingSettingsFitnessAppScreen()Z
    .registers 3

    .line 294
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;-><init>()V

    const-string v1, "com.android.healthfitness.flags.permissions_grouping_settings_fitness_app_screen"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist permissionsGroupingUi()Z
    .registers 3

    .line 301
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;-><init>()V

    const-string v1, "com.android.healthfitness.flags.permissions_grouping_ui"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist personalHealthRecord()Z
    .registers 3

    .line 308
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;-><init>()V

    const-string v1, "com.android.healthfitness.flags.personal_health_record"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist personalHealthRecordEnableExportImport()Z
    .registers 3

    .line 315
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "com.android.healthfitness.flags.personal_health_record_enable_export_import"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist personalHealthRecordEntriesScreen()Z
    .registers 3

    .line 322
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "com.android.healthfitness.flags.personal_health_record_entries_screen"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist phrAllowNullsInPrimitiveValueArrays()Z
    .registers 3

    .line 329
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;-><init>()V

    const-string v1, "com.android.healthfitness.flags.phr_allow_nulls_in_primitive_value_arrays"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist phrChangeLogs()Z
    .registers 3

    .line 336
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;-><init>()V

    const-string v1, "com.android.healthfitness.flags.phr_change_logs"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist phrFhirComplexTypeValidation()Z
    .registers 3

    .line 343
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;-><init>()V

    const-string v1, "com.android.healthfitness.flags.phr_fhir_complex_type_validation"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist phrFhirExtensionValidation()Z
    .registers 3

    .line 350
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;-><init>()V

    const-string v1, "com.android.healthfitness.flags.phr_fhir_extension_validation"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist phrFhirPrimitiveTypeValidation()Z
    .registers 3

    .line 357
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;-><init>()V

    const-string v1, "com.android.healthfitness.flags.phr_fhir_primitive_type_validation"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist phrFhirResourceValidatorUseWeakReference()Z
    .registers 3

    .line 364
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;-><init>()V

    const-string v1, "com.android.healthfitness.flags.phr_fhir_resource_validator_use_weak_reference"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist phrFhirValidationDisallowEmptyObjectsArrays()Z
    .registers 3

    .line 371
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;-><init>()V

    const-string v1, "com.android.healthfitness.flags.phr_fhir_validation_disallow_empty_objects_arrays"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist phrReadMedicalResourcesFixQueryLimit()Z
    .registers 3

    .line 378
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;-><init>()V

    const-string v1, "com.android.healthfitness.flags.phr_read_medical_resources_fix_query_limit"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist phrXhtmlValidation()Z
    .registers 3

    .line 385
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;-><init>()V

    const-string v1, "com.android.healthfitness.flags.phr_xhtml_validation"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist reduceParcelMarshallingCopies()Z
    .registers 3

    .line 392
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;-><init>()V

    const-string v1, "com.android.healthfitness.flags.reduce_parcel_marshalling_copies"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist refactorAggregations()Z
    .registers 3

    .line 399
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;-><init>()V

    const-string v1, "com.android.healthfitness.flags.refactor_aggregations"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist sampleTimeOrdering()Z
    .registers 3

    .line 406
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;-><init>()V

    const-string v1, "com.android.healthfitness.flags.sample_time_ordering"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist smoking()Z
    .registers 3

    .line 413
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "com.android.healthfitness.flags.smoking"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist smokingDb()Z
    .registers 3

    .line 420
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;-><init>()V

    const-string v1, "com.android.healthfitness.flags.smoking_db"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist stepTrackingEnabled()Z
    .registers 3

    .line 427
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;-><init>()V

    const-string v1, "com.android.healthfitness.flags.step_tracking_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist stepTrackingEnabledDb()Z
    .registers 3

    .line 434
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;-><init>()V

    const-string v1, "com.android.healthfitness.flags.step_tracking_enabled_db"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist symptoms()Z
    .registers 3

    .line 441
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;-><init>()V

    const-string v1, "com.android.healthfitness.flags.symptoms"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist symptomsDb()Z
    .registers 3

    .line 448
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;-><init>()V

    const-string v1, "com.android.healthfitness.flags.symptoms_db"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist writeAheadLoggingDb()Z
    .registers 3

    .line 455
    new-instance v0, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;

    invoke-direct {v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;-><init>()V

    const-string v1, "com.android.healthfitness.flags.write_ahead_logging_db"

    invoke-virtual {p0, v1, v0}, Lcom/android/healthfitness/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
