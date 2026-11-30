.class public final Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;


# static fields
.field private static alwaysLoadPastCertsV4:Z = false

.field private static appCompatOption16kb:Z = false

.field private static archiving:Z = false

.field private static aslInApkAppMetadataSource:Z = false

.field private static audioPlaybackCaptureAllowance:Z = false

.field private static changeLauncherBadging:Z = false

.field private static cloudCompilationPm:Z = false

.field private static emergencyInstallPermission:Z = false

.field private static fixDuplicatedFlags:Z = false

.field private static getPackageInfo:Z = false

.field private static getPackageInfoWithFd:Z = false

.field private static getPackageStorageStats:Z = false

.field private static getResolvedApkPath:Z = false

.field private static introduceMediaProcessingType:Z = false

.field private static volatile isCached:Z = false

.field private static provideInfoOfApkInApex:Z = false

.field private static quarantinedEnabled:Z = false

.field private static readInstallInfo:Z = false

.field private static recoverabilityDetection:Z = false

.field private static relativeReferenceIntentFilters:Z = false

.field private static rollbackLifetime:Z = false

.field private static sdkDependencyInstaller:Z = false

.field private static sdkDependencyInstallerDeprecation:Z = false

.field private static sdkLibIndependence:Z = false

.field private static setPreVerifiedDomains:Z = false

.field private static stayStopped:Z = false

.field private static uidBasedProviderLookup:Z = false

.field private static useArtServiceV2:Z = false

.field private static verificationServiceAdb:Z = false

.field private static verifiedDexopt:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private init()V
    .registers 8

    .line 42
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.content.pm"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 43
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x24

    const/4 v4, 0x0

    if-lt v2, v3, :cond_12

    move v5, v0

    goto :goto_18

    :cond_12
    const-string v5, "cloud_compilation_pm"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_18
    sput-boolean v5, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->cloudCompilationPm:Z

    const/16 v5, 0x23

    if-lt v2, v5, :cond_20

    move v6, v0

    goto :goto_26

    .line 44
    :cond_20
    const-string v6, "introduce_media_processing_type"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_26
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->introduceMediaProcessingType:Z

    if-lt v2, v5, :cond_2c

    move v6, v0

    goto :goto_32

    .line 45
    :cond_2c
    const-string v6, "stay_stopped"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_32
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->stayStopped:Z

    if-lt v2, v3, :cond_38

    move v6, v0

    goto :goto_3e

    .line 46
    :cond_38
    const-string v6, "app_compat_option_16kb"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_3e
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->appCompatOption16kb:Z

    .line 47
    const-string v6, "verified_dexopt"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->verifiedDexopt:Z

    .line 48
    const-string v6, "always_load_past_certs_v4"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->alwaysLoadPastCertsV4:Z

    if-lt v2, v5, :cond_54

    move v6, v0

    goto :goto_5a

    .line 49
    :cond_54
    const-string v6, "archiving"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_5a
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->archiving:Z

    if-lt v2, v5, :cond_60

    move v6, v0

    goto :goto_66

    .line 50
    :cond_60
    const-string v6, "asl_in_apk_app_metadata_source"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_66
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->aslInApkAppMetadataSource:Z

    .line 51
    const-string v6, "audio_playback_capture_allowance"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->audioPlaybackCaptureAllowance:Z

    .line 52
    const-string v6, "change_launcher_badging"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->changeLauncherBadging:Z

    if-lt v2, v5, :cond_7c

    move v6, v0

    goto :goto_82

    .line 53
    :cond_7c
    const-string v6, "fix_duplicated_flags"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_82
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->fixDuplicatedFlags:Z

    if-lt v2, v5, :cond_88

    move v6, v0

    goto :goto_8e

    .line 54
    :cond_88
    const-string v6, "get_package_info"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_8e
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->getPackageInfo:Z

    if-lt v2, v3, :cond_94

    move v6, v0

    goto :goto_9a

    .line 55
    :cond_94
    const-string v6, "get_package_info_with_fd"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_9a
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->getPackageInfoWithFd:Z

    if-lt v2, v5, :cond_a0

    move v6, v0

    goto :goto_a6

    .line 56
    :cond_a0
    const-string v6, "get_resolved_apk_path"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_a6
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->getResolvedApkPath:Z

    if-lt v2, v5, :cond_ac

    move v6, v0

    goto :goto_b2

    .line 57
    :cond_ac
    const-string v6, "provide_info_of_apk_in_apex"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_b2
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->provideInfoOfApkInApex:Z

    .line 58
    const-string v6, "quarantined_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->quarantinedEnabled:Z

    if-lt v2, v5, :cond_c0

    move v6, v0

    goto :goto_c6

    .line 59
    :cond_c0
    const-string v6, "read_install_info"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_c6
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->readInstallInfo:Z

    if-lt v2, v5, :cond_cc

    move v6, v0

    goto :goto_d2

    .line 60
    :cond_cc
    const-string v6, "recoverability_detection"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_d2
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->recoverabilityDetection:Z

    if-lt v2, v5, :cond_d8

    move v6, v0

    goto :goto_de

    .line 61
    :cond_d8
    const-string v6, "relative_reference_intent_filters"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_de
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->relativeReferenceIntentFilters:Z

    if-lt v2, v5, :cond_e4

    move v6, v0

    goto :goto_ea

    .line 62
    :cond_e4
    const-string v6, "rollback_lifetime"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_ea
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->rollbackLifetime:Z

    if-lt v2, v3, :cond_f0

    move v6, v0

    goto :goto_f6

    .line 63
    :cond_f0
    const-string v6, "sdk_dependency_installer"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_f6
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->sdkDependencyInstaller:Z

    .line 64
    const-string v6, "sdk_dependency_installer_deprecation"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->sdkDependencyInstallerDeprecation:Z

    .line 65
    const-string v6, "sdk_lib_independence"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->sdkLibIndependence:Z

    if-lt v2, v5, :cond_10c

    move v6, v0

    goto :goto_112

    .line 66
    :cond_10c
    const-string v6, "set_pre_verified_domains"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_112
    sput-boolean v6, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->setPreVerifiedDomains:Z

    if-lt v2, v3, :cond_125

    .line 67
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    const v6, 0x36ee81

    if-lt v3, v6, :cond_125

    move v3, v0

    goto :goto_12b

    :catch_121
    move-exception v1

    goto :goto_15a

    :catch_123
    move-exception v1

    goto :goto_162

    :cond_125
    const-string v3, "uid_based_provider_lookup"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_12b
    sput-boolean v3, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->uidBasedProviderLookup:Z

    if-lt v2, v5, :cond_131

    move v3, v0

    goto :goto_137

    .line 68
    :cond_131
    const-string v3, "use_art_service_v2"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_137
    sput-boolean v3, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->useArtServiceV2:Z

    .line 69
    const-string v3, "verification_service_adb"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->verificationServiceAdb:Z

    if-lt v2, v5, :cond_145

    move v3, v0

    goto :goto_14b

    .line 70
    :cond_145
    const-string v3, "emergency_install_permission"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_14b
    sput-boolean v3, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->emergencyInstallPermission:Z

    if-lt v2, v5, :cond_151

    move v1, v0

    goto :goto_157

    .line 71
    :cond_151
    const-string v2, "get_package_storage_stats"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_157
    sput-boolean v1, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->getPackageStorageStats:Z
    :try_end_159
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_159} :catch_123
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_159} :catch_121

    goto :goto_169

    .line 78
    :goto_15a
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_169

    .line 74
    :goto_162
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :goto_169
    sput-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public alwaysLoadPastCertsV4()Z
    .registers 2

    .line 85
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 86
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 88
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->alwaysLoadPastCertsV4:Z

    return p0
.end method

.method public appCompatOption16kb()Z
    .registers 2

    .line 93
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 94
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 96
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->appCompatOption16kb:Z

    return p0
.end method

.method public archiving()Z
    .registers 2

    .line 101
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 102
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 104
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->archiving:Z

    return p0
.end method

.method public aslInApkAppMetadataSource()Z
    .registers 2

    .line 109
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 110
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 112
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->aslInApkAppMetadataSource:Z

    return p0
.end method

.method public audioPlaybackCaptureAllowance()Z
    .registers 2

    .line 117
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 118
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 120
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->audioPlaybackCaptureAllowance:Z

    return p0
.end method

.method public changeLauncherBadging()Z
    .registers 2

    .line 125
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 126
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 128
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->changeLauncherBadging:Z

    return p0
.end method

.method public cloudCompilationPm()Z
    .registers 2

    .line 133
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 134
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 136
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->cloudCompilationPm:Z

    return p0
.end method

.method public emergencyInstallPermission()Z
    .registers 2

    .line 141
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 142
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 144
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->emergencyInstallPermission:Z

    return p0
.end method

.method public fixDuplicatedFlags()Z
    .registers 2

    .line 149
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 150
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 152
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->fixDuplicatedFlags:Z

    return p0
.end method

.method public getPackageInfo()Z
    .registers 2

    .line 157
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 158
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 160
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->getPackageInfo:Z

    return p0
.end method

.method public getPackageInfoWithFd()Z
    .registers 2

    .line 165
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 166
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 168
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->getPackageInfoWithFd:Z

    return p0
.end method

.method public getPackageStorageStats()Z
    .registers 2

    .line 173
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 174
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 176
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->getPackageStorageStats:Z

    return p0
.end method

.method public getResolvedApkPath()Z
    .registers 2

    .line 181
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 182
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 184
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->getResolvedApkPath:Z

    return p0
.end method

.method public introduceMediaProcessingType()Z
    .registers 2

    .line 189
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 190
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 192
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->introduceMediaProcessingType:Z

    return p0
.end method

.method public provideInfoOfApkInApex()Z
    .registers 2

    .line 197
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 198
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 200
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->provideInfoOfApkInApex:Z

    return p0
.end method

.method public quarantinedEnabled()Z
    .registers 2

    .line 205
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 206
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 208
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->quarantinedEnabled:Z

    return p0
.end method

.method public readInstallInfo()Z
    .registers 2

    .line 213
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 214
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 216
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->readInstallInfo:Z

    return p0
.end method

.method public recoverabilityDetection()Z
    .registers 2

    .line 221
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 222
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 224
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->recoverabilityDetection:Z

    return p0
.end method

.method public relativeReferenceIntentFilters()Z
    .registers 2

    .line 229
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 230
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 232
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->relativeReferenceIntentFilters:Z

    return p0
.end method

.method public rollbackLifetime()Z
    .registers 2

    .line 237
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 238
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 240
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->rollbackLifetime:Z

    return p0
.end method

.method public sdkDependencyInstaller()Z
    .registers 2

    .line 245
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 246
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 248
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->sdkDependencyInstaller:Z

    return p0
.end method

.method public sdkDependencyInstallerDeprecation()Z
    .registers 2

    .line 253
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 254
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 256
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->sdkDependencyInstallerDeprecation:Z

    return p0
.end method

.method public sdkLibIndependence()Z
    .registers 2

    .line 261
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 262
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 264
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->sdkLibIndependence:Z

    return p0
.end method

.method public setPreVerifiedDomains()Z
    .registers 2

    .line 269
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 270
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 272
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->setPreVerifiedDomains:Z

    return p0
.end method

.method public stayStopped()Z
    .registers 2

    .line 277
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 278
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 280
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->stayStopped:Z

    return p0
.end method

.method public uidBasedProviderLookup()Z
    .registers 2

    .line 285
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 286
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 288
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->uidBasedProviderLookup:Z

    return p0
.end method

.method public useArtServiceV2()Z
    .registers 2

    .line 293
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 294
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 296
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->useArtServiceV2:Z

    return p0
.end method

.method public verificationServiceAdb()Z
    .registers 2

    .line 301
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 302
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 304
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->verificationServiceAdb:Z

    return p0
.end method

.method public verifiedDexopt()Z
    .registers 2

    .line 309
    sget-boolean v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 310
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->init()V

    .line 312
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;->verifiedDexopt:Z

    return p0
.end method
