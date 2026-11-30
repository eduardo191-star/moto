.class public final Lcom/android/permission/jarjar/android/content/pm/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags; = null

.field public static final FLAG_ALWAYS_LOAD_PAST_CERTS_V4:Ljava/lang/String; = "android.content.pm.always_load_past_certs_v4"

.field public static final FLAG_APP_COMPAT_OPTION_16KB:Ljava/lang/String; = "android.content.pm.app_compat_option_16kb"

.field public static final FLAG_ARCHIVING:Ljava/lang/String; = "android.content.pm.archiving"

.field public static final FLAG_ASL_IN_APK_APP_METADATA_SOURCE:Ljava/lang/String; = "android.content.pm.asl_in_apk_app_metadata_source"

.field public static final FLAG_AUDIO_PLAYBACK_CAPTURE_ALLOWANCE:Ljava/lang/String; = "android.content.pm.audio_playback_capture_allowance"

.field public static final FLAG_CHANGE_LAUNCHER_BADGING:Ljava/lang/String; = "android.content.pm.change_launcher_badging"

.field public static final FLAG_CLOUD_COMPILATION_PM:Ljava/lang/String; = "android.content.pm.cloud_compilation_pm"

.field public static final FLAG_EMERGENCY_INSTALL_PERMISSION:Ljava/lang/String; = "android.content.pm.emergency_install_permission"

.field public static final FLAG_FIX_DUPLICATED_FLAGS:Ljava/lang/String; = "android.content.pm.fix_duplicated_flags"

.field public static final FLAG_GET_PACKAGE_INFO:Ljava/lang/String; = "android.content.pm.get_package_info"

.field public static final FLAG_GET_PACKAGE_INFO_WITH_FD:Ljava/lang/String; = "android.content.pm.get_package_info_with_fd"

.field public static final FLAG_GET_PACKAGE_STORAGE_STATS:Ljava/lang/String; = "android.content.pm.get_package_storage_stats"

.field public static final FLAG_GET_RESOLVED_APK_PATH:Ljava/lang/String; = "android.content.pm.get_resolved_apk_path"

.field public static final FLAG_INTRODUCE_MEDIA_PROCESSING_TYPE:Ljava/lang/String; = "android.content.pm.introduce_media_processing_type"

.field public static final FLAG_PROVIDE_INFO_OF_APK_IN_APEX:Ljava/lang/String; = "android.content.pm.provide_info_of_apk_in_apex"

.field public static final FLAG_QUARANTINED_ENABLED:Ljava/lang/String; = "android.content.pm.quarantined_enabled"

.field public static final FLAG_READ_INSTALL_INFO:Ljava/lang/String; = "android.content.pm.read_install_info"

.field public static final FLAG_RECOVERABILITY_DETECTION:Ljava/lang/String; = "android.content.pm.recoverability_detection"

.field public static final FLAG_RELATIVE_REFERENCE_INTENT_FILTERS:Ljava/lang/String; = "android.content.pm.relative_reference_intent_filters"

.field public static final FLAG_ROLLBACK_LIFETIME:Ljava/lang/String; = "android.content.pm.rollback_lifetime"

.field public static final FLAG_SDK_DEPENDENCY_INSTALLER:Ljava/lang/String; = "android.content.pm.sdk_dependency_installer"

.field public static final FLAG_SDK_DEPENDENCY_INSTALLER_DEPRECATION:Ljava/lang/String; = "android.content.pm.sdk_dependency_installer_deprecation"

.field public static final FLAG_SDK_LIB_INDEPENDENCE:Ljava/lang/String; = "android.content.pm.sdk_lib_independence"

.field public static final FLAG_SET_PRE_VERIFIED_DOMAINS:Ljava/lang/String; = "android.content.pm.set_pre_verified_domains"

.field public static final FLAG_STAY_STOPPED:Ljava/lang/String; = "android.content.pm.stay_stopped"

.field public static final FLAG_UID_BASED_PROVIDER_LOOKUP:Ljava/lang/String; = "android.content.pm.uid_based_provider_lookup"

.field public static final FLAG_USE_ART_SERVICE_V2:Ljava/lang/String; = "android.content.pm.use_art_service_v2"

.field public static final FLAG_VERIFICATION_SERVICE_ADB:Ljava/lang/String; = "android.content.pm.verification_service_adb"

.field public static final FLAG_VERIFIED_DEXOPT:Ljava/lang/String; = "android.content.pm.verified_dexopt"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 245
    new-instance v0, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static alwaysLoadPastCertsV4()Z
    .registers 1

    .line 67
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->alwaysLoadPastCertsV4()Z

    move-result v0

    return v0
.end method

.method public static appCompatOption16kb()Z
    .registers 2

    .line 71
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 74
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->appCompatOption16kb()Z

    move-result v0

    return v0
.end method

.method public static archiving()Z
    .registers 2

    .line 78
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 81
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->archiving()Z

    move-result v0

    return v0
.end method

.method public static aslInApkAppMetadataSource()Z
    .registers 2

    .line 85
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 88
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->aslInApkAppMetadataSource()Z

    move-result v0

    return v0
.end method

.method public static audioPlaybackCaptureAllowance()Z
    .registers 1

    .line 92
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->audioPlaybackCaptureAllowance()Z

    move-result v0

    return v0
.end method

.method public static changeLauncherBadging()Z
    .registers 1

    .line 96
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->changeLauncherBadging()Z

    move-result v0

    return v0
.end method

.method public static cloudCompilationPm()Z
    .registers 2

    .line 100
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 103
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->cloudCompilationPm()Z

    move-result v0

    return v0
.end method

.method public static emergencyInstallPermission()Z
    .registers 2

    .line 107
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 110
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->emergencyInstallPermission()Z

    move-result v0

    return v0
.end method

.method public static fixDuplicatedFlags()Z
    .registers 2

    .line 114
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 117
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->fixDuplicatedFlags()Z

    move-result v0

    return v0
.end method

.method public static getPackageInfo()Z
    .registers 2

    .line 121
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 124
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->getPackageInfo()Z

    move-result v0

    return v0
.end method

.method public static getPackageInfoWithFd()Z
    .registers 2

    .line 128
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 131
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->getPackageInfoWithFd()Z

    move-result v0

    return v0
.end method

.method public static getPackageStorageStats()Z
    .registers 2

    .line 135
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 138
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->getPackageStorageStats()Z

    move-result v0

    return v0
.end method

.method public static getResolvedApkPath()Z
    .registers 2

    .line 142
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 145
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->getResolvedApkPath()Z

    move-result v0

    return v0
.end method

.method public static introduceMediaProcessingType()Z
    .registers 2

    .line 149
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 152
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->introduceMediaProcessingType()Z

    move-result v0

    return v0
.end method

.method public static provideInfoOfApkInApex()Z
    .registers 2

    .line 156
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 159
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->provideInfoOfApkInApex()Z

    move-result v0

    return v0
.end method

.method public static quarantinedEnabled()Z
    .registers 1

    .line 163
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->quarantinedEnabled()Z

    move-result v0

    return v0
.end method

.method public static readInstallInfo()Z
    .registers 2

    .line 167
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 170
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->readInstallInfo()Z

    move-result v0

    return v0
.end method

.method public static recoverabilityDetection()Z
    .registers 2

    .line 174
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 177
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->recoverabilityDetection()Z

    move-result v0

    return v0
.end method

.method public static relativeReferenceIntentFilters()Z
    .registers 2

    .line 181
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 184
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->relativeReferenceIntentFilters()Z

    move-result v0

    return v0
.end method

.method public static rollbackLifetime()Z
    .registers 2

    .line 188
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 191
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->rollbackLifetime()Z

    move-result v0

    return v0
.end method

.method public static sdkDependencyInstaller()Z
    .registers 2

    .line 195
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 198
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->sdkDependencyInstaller()Z

    move-result v0

    return v0
.end method

.method public static sdkDependencyInstallerDeprecation()Z
    .registers 1

    .line 202
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->sdkDependencyInstallerDeprecation()Z

    move-result v0

    return v0
.end method

.method public static sdkLibIndependence()Z
    .registers 1

    .line 206
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->sdkLibIndependence()Z

    move-result v0

    return v0
.end method

.method public static setPreVerifiedDomains()Z
    .registers 2

    .line 210
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 213
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->setPreVerifiedDomains()Z

    move-result v0

    return v0
.end method

.method public static stayStopped()Z
    .registers 2

    .line 217
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 220
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->stayStopped()Z

    move-result v0

    return v0
.end method

.method public static uidBasedProviderLookup()Z
    .registers 2

    .line 224
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 227
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->uidBasedProviderLookup()Z

    move-result v0

    return v0
.end method

.method public static useArtServiceV2()Z
    .registers 2

    .line 231
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 234
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->useArtServiceV2()Z

    move-result v0

    return v0
.end method

.method public static verificationServiceAdb()Z
    .registers 1

    .line 238
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->verificationServiceAdb()Z

    move-result v0

    return v0
.end method

.method public static verifiedDexopt()Z
    .registers 1

    .line 242
    sget-object v0, Lcom/android/permission/jarjar/android/content/pm/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/content/pm/FeatureFlags;->verifiedDexopt()Z

    move-result v0

    return v0
.end method
