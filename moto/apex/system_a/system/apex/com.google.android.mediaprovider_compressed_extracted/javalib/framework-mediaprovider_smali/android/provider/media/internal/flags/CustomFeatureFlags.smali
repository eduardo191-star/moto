.class public Landroid/provider/media/internal/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Landroid/provider/media/internal/flags/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/provider/media/internal/flags/FeatureFlags;",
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
            "Landroid/provider/media/internal/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 15
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Landroid/provider/media/internal/flags/FeatureFlags;>;>;"
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 482
    new-instance v1, Ljava/util/HashSet;

    const-string v64, "android.provider.media.internal.flags.version_lockdown"

    const-string v65, ""

    const-string v2, "android.provider.media.internal.flags.access_media_owner_package_name_permission"

    const-string v3, "android.provider.media.internal.flags.audio_sample_columns"

    const-string v4, "android.provider.media.internal.flags.cloud_media_provider_search"

    const-string v5, "android.provider.media.internal.flags.cloud_provider_albums_as_category_api"

    const-string v6, "android.provider.media.internal.flags.enable_backup_and_restore"

    const-string v7, "android.provider.media.internal.flags.enable_cloud_media_provider_capabilities"

    const-string v8, "android.provider.media.internal.flags.enable_custom_work_manager_thread_pool"

    const-string v9, "android.provider.media.internal.flags.enable_embedded_photopicker"

    const-string v10, "android.provider.media.internal.flags.enable_embedded_picker_expanded_highlight_type_api"

    const-string v11, "android.provider.media.internal.flags.enable_exclusion_list_for_default_folders"

    const-string v12, "android.provider.media.internal.flags.enable_generation_number_recovery"

    const-string v13, "android.provider.media.internal.flags.enable_local_media_provider_capabilities"

    const-string v14, "android.provider.media.internal.flags.enable_mark_is_favorite_status_api"

    const-string v15, "android.provider.media.internal.flags.enable_mark_media_as_favorite_api"

    const-string v16, "android.provider.media.internal.flags.enable_media_background_thread"

    const-string v17, "android.provider.media.internal.flags.enable_media_documents_provider_allfiles_root"

    const-string v18, "android.provider.media.internal.flags.enable_media_processing"

    const-string v19, "android.provider.media.internal.flags.enable_media_processing_service"

    const-string v20, "android.provider.media.internal.flags.enable_media_search"

    const-string v21, "android.provider.media.internal.flags.enable_mime_type_fix_for_android_15"

    const-string v22, "android.provider.media.internal.flags.enable_modern_photopicker"

    const-string v23, "android.provider.media.internal.flags.enable_modern_photopicker_cloud_settings_page"

    const-string v24, "android.provider.media.internal.flags.enable_next_generation_number"

    const-string v25, "android.provider.media.internal.flags.enable_oem_metadata"

    const-string v26, "android.provider.media.internal.flags.enable_oem_metadata_update"

    const-string v27, "android.provider.media.internal.flags.enable_oem_metadata_using_mimetype"

    const-string v28, "android.provider.media.internal.flags.enable_parallel_fuse_dir_ops"

    const-string v29, "android.provider.media.internal.flags.enable_photopicker_datescrubber"

    const-string v30, "android.provider.media.internal.flags.enable_photopicker_delete_history_suggestion"

    const-string v31, "android.provider.media.internal.flags.enable_photopicker_desktop"

    const-string v32, "android.provider.media.internal.flags.enable_photopicker_location_metadata"

    const-string v33, "android.provider.media.internal.flags.enable_photopicker_offline_banners"

    const-string v34, "android.provider.media.internal.flags.enable_photopicker_search"

    const-string v35, "android.provider.media.internal.flags.enable_photopicker_selection_params_usage"

    const-string v36, "android.provider.media.internal.flags.enable_photopicker_thumbnail_preload"

    const-string v37, "android.provider.media.internal.flags.enable_photopicker_transcoding"

    const-string v38, "android.provider.media.internal.flags.enable_photopicker_ui_customization_params_usage"

    const-string v39, "android.provider.media.internal.flags.enable_picker_highlight_search_results_apis"

    const-string v40, "android.provider.media.internal.flags.enable_picker_location_metadata_api"

    const-string v41, "android.provider.media.internal.flags.enable_sd_card_category"

    const-string v42, "android.provider.media.internal.flags.enable_special_format_column"

    const-string v43, "android.provider.media.internal.flags.enable_stable_uris_for_external_primary_volume"

    const-string v44, "android.provider.media.internal.flags.enable_stable_uris_for_public_volume"

    const-string v45, "android.provider.media.internal.flags.enable_trash_and_restore_by_file_path_api"

    const-string v46, "android.provider.media.internal.flags.enable_unicode_check"

    const-string v47, "android.provider.media.internal.flags.enable_xattr_removal_for_removed_users"

    const-string v48, "android.provider.media.internal.flags.exclude_unreliable_volumes"

    const-string v49, "android.provider.media.internal.flags.fetch_cloud_albums_as_categories"

    const-string v50, "android.provider.media.internal.flags.highlight_search_results_feature"

    const-string v51, "android.provider.media.internal.flags.index_media_latitude_longitude"

    const-string v52, "android.provider.media.internal.flags.inferred_media_date"

    const-string v53, "android.provider.media.internal.flags.media_cognition_service"

    const-string v54, "android.provider.media.internal.flags.media_store_open_file"

    const-string v55, "android.provider.media.internal.flags.motion_photo_intent"

    const-string v56, "android.provider.media.internal.flags.photopicker_polaroid"

    const-string v57, "android.provider.media.internal.flags.pick_ordered_images"

    const-string v58, "android.provider.media.internal.flags.picker_accent_color"

    const-string v59, "android.provider.media.internal.flags.picker_default_tab"

    const-string v60, "android.provider.media.internal.flags.picker_pre_selection_extra"

    const-string v61, "android.provider.media.internal.flags.picker_recent_selection"

    const-string v62, "android.provider.media.internal.flags.query_leveldb_for_file_attributes"

    const-string v63, "android.provider.media.internal.flags.revoke_access_owned_photos"

    filled-new-array/range {v2 .. v65}, [Ljava/lang/String;

    move-result-object v2

    .line 483
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Landroid/provider/media/internal/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 16
    move-object/from16 v1, p1

    iput-object v1, v0, Landroid/provider/media/internal/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 17
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2

    .line 407
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public blacklist accessMediaOwnerPackageNamePermission()Z
    .registers 3

    .line 21
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;-><init>()V

    const-string v1, "android.provider.media.internal.flags.access_media_owner_package_name_permission"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist audioSampleColumns()Z
    .registers 3

    .line 27
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;-><init>()V

    const-string v1, "android.provider.media.internal.flags.audio_sample_columns"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist cloudMediaProviderSearch()Z
    .registers 3

    .line 33
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;-><init>()V

    const-string v1, "android.provider.media.internal.flags.cloud_media_provider_search"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist cloudProviderAlbumsAsCategoryApi()Z
    .registers 3

    .line 39
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;-><init>()V

    const-string v1, "android.provider.media.internal.flags.cloud_provider_albums_as_category_api"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableBackupAndRestore()Z
    .registers 3

    .line 45
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_backup_and_restore"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableCloudMediaProviderCapabilities()Z
    .registers 3

    .line 51
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_cloud_media_provider_capabilities"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableCustomWorkManagerThreadPool()Z
    .registers 3

    .line 57
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_custom_work_manager_thread_pool"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableEmbeddedPhotopicker()Z
    .registers 3

    .line 63
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_embedded_photopicker"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableEmbeddedPickerExpandedHighlightTypeApi()Z
    .registers 3

    .line 69
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_embedded_picker_expanded_highlight_type_api"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableExclusionListForDefaultFolders()Z
    .registers 3

    .line 75
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_exclusion_list_for_default_folders"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableGenerationNumberRecovery()Z
    .registers 3

    .line 81
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_generation_number_recovery"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableLocalMediaProviderCapabilities()Z
    .registers 3

    .line 87
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_local_media_provider_capabilities"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableMarkIsFavoriteStatusApi()Z
    .registers 3

    .line 93
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_mark_is_favorite_status_api"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableMarkMediaAsFavoriteApi()Z
    .registers 3

    .line 99
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_mark_media_as_favorite_api"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableMediaBackgroundThread()Z
    .registers 3

    .line 105
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_media_background_thread"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableMediaDocumentsProviderAllfilesRoot()Z
    .registers 3

    .line 111
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_media_documents_provider_allfiles_root"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableMediaProcessing()Z
    .registers 3

    .line 117
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_media_processing"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableMediaProcessingService()Z
    .registers 3

    .line 123
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_media_processing_service"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableMediaSearch()Z
    .registers 3

    .line 129
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_media_search"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableMimeTypeFixForAndroid15()Z
    .registers 3

    .line 135
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_mime_type_fix_for_android_15"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableModernPhotopicker()Z
    .registers 3

    .line 141
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_modern_photopicker"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableModernPhotopickerCloudSettingsPage()Z
    .registers 3

    .line 147
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_modern_photopicker_cloud_settings_page"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableNextGenerationNumber()Z
    .registers 3

    .line 153
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_next_generation_number"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableOemMetadata()Z
    .registers 3

    .line 159
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_oem_metadata"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableOemMetadataUpdate()Z
    .registers 3

    .line 165
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_oem_metadata_update"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableOemMetadataUsingMimetype()Z
    .registers 3

    .line 171
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_oem_metadata_using_mimetype"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableParallelFuseDirOps()Z
    .registers 3

    .line 177
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_parallel_fuse_dir_ops"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePhotopickerDatescrubber()Z
    .registers 3

    .line 183
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_photopicker_datescrubber"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePhotopickerDeleteHistorySuggestion()Z
    .registers 3

    .line 189
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_photopicker_delete_history_suggestion"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePhotopickerDesktop()Z
    .registers 3

    .line 195
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_photopicker_desktop"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePhotopickerLocationMetadata()Z
    .registers 3

    .line 201
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_photopicker_location_metadata"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePhotopickerOfflineBanners()Z
    .registers 3

    .line 207
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_photopicker_offline_banners"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePhotopickerSearch()Z
    .registers 3

    .line 213
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_photopicker_search"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePhotopickerSelectionParamsUsage()Z
    .registers 3

    .line 219
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_photopicker_selection_params_usage"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePhotopickerThumbnailPreload()Z
    .registers 3

    .line 225
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_photopicker_thumbnail_preload"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePhotopickerTranscoding()Z
    .registers 3

    .line 231
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_photopicker_transcoding"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePhotopickerUiCustomizationParamsUsage()Z
    .registers 3

    .line 237
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_photopicker_ui_customization_params_usage"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePickerHighlightSearchResultsApis()Z
    .registers 3

    .line 243
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_picker_highlight_search_results_apis"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePickerLocationMetadataApi()Z
    .registers 3

    .line 249
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_picker_location_metadata_api"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableSdCardCategory()Z
    .registers 3

    .line 255
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_sd_card_category"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableSpecialFormatColumn()Z
    .registers 3

    .line 261
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_special_format_column"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableStableUrisForExternalPrimaryVolume()Z
    .registers 3

    .line 267
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_stable_uris_for_external_primary_volume"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableStableUrisForPublicVolume()Z
    .registers 3

    .line 273
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_stable_uris_for_public_volume"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableTrashAndRestoreByFilePathApi()Z
    .registers 3

    .line 279
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_trash_and_restore_by_file_path_api"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableUnicodeCheck()Z
    .registers 3

    .line 285
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_unicode_check"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableXattrRemovalForRemovedUsers()Z
    .registers 3

    .line 291
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;-><init>()V

    const-string v1, "android.provider.media.internal.flags.enable_xattr_removal_for_removed_users"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist excludeUnreliableVolumes()Z
    .registers 3

    .line 297
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "android.provider.media.internal.flags.exclude_unreliable_volumes"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fetchCloudAlbumsAsCategories()Z
    .registers 3

    .line 303
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;-><init>()V

    const-string v1, "android.provider.media.internal.flags.fetch_cloud_albums_as_categories"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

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

    .line 415
    const-string v62, "android.provider.media.internal.flags.revoke_access_owned_photos"

    const-string v63, "android.provider.media.internal.flags.version_lockdown"

    const-string v1, "android.provider.media.internal.flags.access_media_owner_package_name_permission"

    const-string v2, "android.provider.media.internal.flags.audio_sample_columns"

    const-string v3, "android.provider.media.internal.flags.cloud_media_provider_search"

    const-string v4, "android.provider.media.internal.flags.cloud_provider_albums_as_category_api"

    const-string v5, "android.provider.media.internal.flags.enable_backup_and_restore"

    const-string v6, "android.provider.media.internal.flags.enable_cloud_media_provider_capabilities"

    const-string v7, "android.provider.media.internal.flags.enable_custom_work_manager_thread_pool"

    const-string v8, "android.provider.media.internal.flags.enable_embedded_photopicker"

    const-string v9, "android.provider.media.internal.flags.enable_embedded_picker_expanded_highlight_type_api"

    const-string v10, "android.provider.media.internal.flags.enable_exclusion_list_for_default_folders"

    const-string v11, "android.provider.media.internal.flags.enable_generation_number_recovery"

    const-string v12, "android.provider.media.internal.flags.enable_local_media_provider_capabilities"

    const-string v13, "android.provider.media.internal.flags.enable_mark_is_favorite_status_api"

    const-string v14, "android.provider.media.internal.flags.enable_mark_media_as_favorite_api"

    const-string v15, "android.provider.media.internal.flags.enable_media_background_thread"

    const-string v16, "android.provider.media.internal.flags.enable_media_documents_provider_allfiles_root"

    const-string v17, "android.provider.media.internal.flags.enable_media_processing"

    const-string v18, "android.provider.media.internal.flags.enable_media_processing_service"

    const-string v19, "android.provider.media.internal.flags.enable_media_search"

    const-string v20, "android.provider.media.internal.flags.enable_mime_type_fix_for_android_15"

    const-string v21, "android.provider.media.internal.flags.enable_modern_photopicker"

    const-string v22, "android.provider.media.internal.flags.enable_modern_photopicker_cloud_settings_page"

    const-string v23, "android.provider.media.internal.flags.enable_next_generation_number"

    const-string v24, "android.provider.media.internal.flags.enable_oem_metadata"

    const-string v25, "android.provider.media.internal.flags.enable_oem_metadata_update"

    const-string v26, "android.provider.media.internal.flags.enable_oem_metadata_using_mimetype"

    const-string v27, "android.provider.media.internal.flags.enable_parallel_fuse_dir_ops"

    const-string v28, "android.provider.media.internal.flags.enable_photopicker_datescrubber"

    const-string v29, "android.provider.media.internal.flags.enable_photopicker_delete_history_suggestion"

    const-string v30, "android.provider.media.internal.flags.enable_photopicker_desktop"

    const-string v31, "android.provider.media.internal.flags.enable_photopicker_location_metadata"

    const-string v32, "android.provider.media.internal.flags.enable_photopicker_offline_banners"

    const-string v33, "android.provider.media.internal.flags.enable_photopicker_search"

    const-string v34, "android.provider.media.internal.flags.enable_photopicker_selection_params_usage"

    const-string v35, "android.provider.media.internal.flags.enable_photopicker_thumbnail_preload"

    const-string v36, "android.provider.media.internal.flags.enable_photopicker_transcoding"

    const-string v37, "android.provider.media.internal.flags.enable_photopicker_ui_customization_params_usage"

    const-string v38, "android.provider.media.internal.flags.enable_picker_highlight_search_results_apis"

    const-string v39, "android.provider.media.internal.flags.enable_picker_location_metadata_api"

    const-string v40, "android.provider.media.internal.flags.enable_sd_card_category"

    const-string v41, "android.provider.media.internal.flags.enable_special_format_column"

    const-string v42, "android.provider.media.internal.flags.enable_stable_uris_for_external_primary_volume"

    const-string v43, "android.provider.media.internal.flags.enable_stable_uris_for_public_volume"

    const-string v44, "android.provider.media.internal.flags.enable_trash_and_restore_by_file_path_api"

    const-string v45, "android.provider.media.internal.flags.enable_unicode_check"

    const-string v46, "android.provider.media.internal.flags.enable_xattr_removal_for_removed_users"

    const-string v47, "android.provider.media.internal.flags.exclude_unreliable_volumes"

    const-string v48, "android.provider.media.internal.flags.fetch_cloud_albums_as_categories"

    const-string v49, "android.provider.media.internal.flags.highlight_search_results_feature"

    const-string v50, "android.provider.media.internal.flags.index_media_latitude_longitude"

    const-string v51, "android.provider.media.internal.flags.inferred_media_date"

    const-string v52, "android.provider.media.internal.flags.media_cognition_service"

    const-string v53, "android.provider.media.internal.flags.media_store_open_file"

    const-string v54, "android.provider.media.internal.flags.motion_photo_intent"

    const-string v55, "android.provider.media.internal.flags.photopicker_polaroid"

    const-string v56, "android.provider.media.internal.flags.pick_ordered_images"

    const-string v57, "android.provider.media.internal.flags.picker_accent_color"

    const-string v58, "android.provider.media.internal.flags.picker_default_tab"

    const-string v59, "android.provider.media.internal.flags.picker_pre_selection_extra"

    const-string v60, "android.provider.media.internal.flags.picker_recent_selection"

    const-string v61, "android.provider.media.internal.flags.query_leveldb_for_file_attributes"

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
            "Landroid/provider/media/internal/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 411
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/provider/media/internal/flags/FeatureFlags;>;"
    iget-object v0, p0, Landroid/provider/media/internal/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist highlightSearchResultsFeature()Z
    .registers 3

    .line 309
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;-><init>()V

    const-string v1, "android.provider.media.internal.flags.highlight_search_results_feature"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist indexMediaLatitudeLongitude()Z
    .registers 3

    .line 315
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;-><init>()V

    const-string v1, "android.provider.media.internal.flags.index_media_latitude_longitude"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist inferredMediaDate()Z
    .registers 3

    .line 321
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;-><init>()V

    const-string v1, "android.provider.media.internal.flags.inferred_media_date"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 398
    iget-object v0, p0, Landroid/provider/media/internal/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 399
    invoke-direct {p0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->isOptimizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 400
    const/4 v0, 0x1

    return v0

    .line 402
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist mediaCognitionService()Z
    .registers 3

    .line 327
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;-><init>()V

    const-string v1, "android.provider.media.internal.flags.media_cognition_service"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist mediaStoreOpenFile()Z
    .registers 3

    .line 333
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;-><init>()V

    const-string v1, "android.provider.media.internal.flags.media_store_open_file"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist motionPhotoIntent()Z
    .registers 3

    .line 339
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "android.provider.media.internal.flags.motion_photo_intent"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist photopickerPolaroid()Z
    .registers 3

    .line 345
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;-><init>()V

    const-string v1, "android.provider.media.internal.flags.photopicker_polaroid"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist pickOrderedImages()Z
    .registers 3

    .line 351
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;-><init>()V

    const-string v1, "android.provider.media.internal.flags.pick_ordered_images"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist pickerAccentColor()Z
    .registers 3

    .line 357
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;-><init>()V

    const-string v1, "android.provider.media.internal.flags.picker_accent_color"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist pickerDefaultTab()Z
    .registers 3

    .line 363
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;-><init>()V

    const-string v1, "android.provider.media.internal.flags.picker_default_tab"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist pickerPreSelectionExtra()Z
    .registers 3

    .line 369
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;-><init>()V

    const-string v1, "android.provider.media.internal.flags.picker_pre_selection_extra"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist pickerRecentSelection()Z
    .registers 3

    .line 375
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "android.provider.media.internal.flags.picker_recent_selection"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist queryLeveldbForFileAttributes()Z
    .registers 3

    .line 381
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "android.provider.media.internal.flags.query_leveldb_for_file_attributes"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist revokeAccessOwnedPhotos()Z
    .registers 3

    .line 387
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "android.provider.media.internal.flags.revoke_access_owned_photos"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist versionLockdown()Z
    .registers 3

    .line 393
    new-instance v0, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;

    invoke-direct {v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;-><init>()V

    const-string v1, "android.provider.media.internal.flags.version_lockdown"

    invoke-virtual {p0, v1, v0}, Landroid/provider/media/internal/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
