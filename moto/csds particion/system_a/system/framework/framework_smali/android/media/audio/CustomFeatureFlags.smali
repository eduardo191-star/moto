.class public Landroid/media/audio/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Landroid/media/audio/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/media/audio/FeatureFlags;",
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
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/media/audio/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 17
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Landroid/media/audio/FeatureFlags;>;>;"
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 154
    new-instance v1, Ljava/util/HashSet;

    const-string v15, "android.media.audio.volume_ringer_api_hardening"

    const-string v16, ""

    const-string v2, "android.media.audio.auto_public_volume_api_hardening"

    const-string v3, "android.media.audio.automatic_bt_device_type"

    const-string v4, "android.media.audio.feature_spatial_audio_headtracking_low_latency"

    const-string v5, "android.media.audio.focus_exclusive_with_recording"

    const-string v6, "android.media.audio.focus_freeze_test_api"

    const-string v7, "android.media.audio.foreground_audio_control"

    const-string v8, "android.media.audio.loudness_configurator_api"

    const-string v9, "android.media.audio.mtk_audio_manager_api"

    const-string v10, "android.media.audio.mute_background_audio"

    const-string v11, "android.media.audio.ro_foreground_audio_control"

    const-string v12, "android.media.audio.ro_volume_ringer_api_hardening"

    const-string v13, "android.media.audio.sco_managed_by_audio"

    const-string v14, "android.media.audio.supported_device_types_api"

    filled-new-array/range {v2 .. v16}, [Ljava/lang/String;

    move-result-object v2

    .line 155
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Landroid/media/audio/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 18
    move-object/from16 v1, p1

    iput-object v1, v0, Landroid/media/audio/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 19
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2

    .line 128
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public greylist autoPublicVolumeApiHardening()Z
    .registers 3

    .line 23
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "android.media.audio.auto_public_volume_api_hardening"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist automaticBtDeviceType()Z
    .registers 3

    .line 30
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "android.media.audio.automatic_bt_device_type"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist featureSpatialAudioHeadtrackingLowLatency()Z
    .registers 3

    .line 37
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "android.media.audio.feature_spatial_audio_headtracking_low_latency"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist focusExclusiveWithRecording()Z
    .registers 3

    .line 44
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "android.media.audio.focus_exclusive_with_recording"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist focusFreezeTestApi()Z
    .registers 3

    .line 51
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "android.media.audio.focus_freeze_test_api"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist foregroundAudioControl()Z
    .registers 3

    .line 58
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "android.media.audio.foreground_audio_control"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 136
    const-string v12, "android.media.audio.supported_device_types_api"

    const-string v13, "android.media.audio.volume_ringer_api_hardening"

    const-string v0, "android.media.audio.auto_public_volume_api_hardening"

    const-string v1, "android.media.audio.automatic_bt_device_type"

    const-string v2, "android.media.audio.feature_spatial_audio_headtracking_low_latency"

    const-string v3, "android.media.audio.focus_exclusive_with_recording"

    const-string v4, "android.media.audio.focus_freeze_test_api"

    const-string v5, "android.media.audio.foreground_audio_control"

    const-string v6, "android.media.audio.loudness_configurator_api"

    const-string v7, "android.media.audio.mtk_audio_manager_api"

    const-string v8, "android.media.audio.mute_background_audio"

    const-string v9, "android.media.audio.ro_foreground_audio_control"

    const-string v10, "android.media.audio.ro_volume_ringer_api_hardening"

    const-string v11, "android.media.audio.sco_managed_by_audio"

    filled-new-array/range {v0 .. v13}, [Ljava/lang/String;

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
            "Landroid/media/audio/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 132
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/media/audio/FeatureFlags;>;"
    iget-object v0, p0, Landroid/media/audio/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 119
    iget-object v0, p0, Landroid/media/audio/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 120
    invoke-direct {p0}, Landroid/media/audio/CustomFeatureFlags;->isOptimizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 121
    const/4 v0, 0x1

    return v0

    .line 123
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public greylist loudnessConfiguratorApi()Z
    .registers 3

    .line 65
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "android.media.audio.loudness_configurator_api"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist mtkAudioManagerApi()Z
    .registers 3

    .line 72
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "android.media.audio.mtk_audio_manager_api"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist muteBackgroundAudio()Z
    .registers 3

    .line 79
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "android.media.audio.mute_background_audio"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist roForegroundAudioControl()Z
    .registers 3

    .line 86
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "android.media.audio.ro_foreground_audio_control"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist roVolumeRingerApiHardening()Z
    .registers 3

    .line 93
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "android.media.audio.ro_volume_ringer_api_hardening"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist scoManagedByAudio()Z
    .registers 3

    .line 100
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "android.media.audio.sco_managed_by_audio"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist supportedDeviceTypesApi()Z
    .registers 3

    .line 107
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "android.media.audio.supported_device_types_api"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist volumeRingerApiHardening()Z
    .registers 3

    .line 114
    new-instance v0, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Landroid/media/audio/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "android.media.audio.volume_ringer_api_hardening"

    invoke-virtual {p0, v1, v0}, Landroid/media/audio/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
