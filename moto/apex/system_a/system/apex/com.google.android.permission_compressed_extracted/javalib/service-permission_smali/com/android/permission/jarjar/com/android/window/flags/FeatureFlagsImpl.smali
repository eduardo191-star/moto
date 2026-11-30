.class public final Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;


# static fields
.field private static alwaysUpdateWallpaperPermission:Z = false

.field private static appCompatPropertiesApi:Z = false

.field private static assistDisplayIdPublic:Z = false

.field private static balAdditionalStartModes:Z = false

.field private static balSendIntentWithOptions:Z = false

.field private static balStrictModeRo:Z = false

.field private static coverDisplayOptIn:Z = false

.field private static density390Api:Z = false

.field private static deprecateMakeTaskLaunchBehind:Z = false

.field private static enableDesktopWindowingAppToWebEducation:Z = false

.field private static enableInteractivePictureInPicture:Z = false

.field private static enableRequireMovableTaskApi:Z = false

.field private static enableWindowRepositioningApi:Z = false

.field private static enforceEdgeToEdge:Z = false

.field private static excludeCaptionInsetsOptOutApi:Z = false

.field private static fixHideOverlayApi:Z = false

.field private static volatile isCached:Z = false

.field private static jankApi:Z = false

.field private static mirrorSurfaceApi:Z = false

.field private static multiCrop:Z = false

.field private static predictiveBackPrioritySystemNavigationObserver:Z = false

.field private static predictiveBackSwipeEdgeNoneApi:Z = false

.field private static predictiveBackSystemOverrideCallback:Z = false

.field private static predictiveBackTimestampApi:Z = false

.field private static screenRecordingCallbacks:Z = false

.field private static scvhSetFocusableApi:Z = false

.field private static sdkDesiredPresentTime:Z = false

.field private static touchPassThroughOptIn:Z = false

.field private static untrustedEmbeddingAnyAppPermission:Z = false

.field private static untrustedEmbeddingStateSharing:Z = false

.field private static vdmForceAppUniversalResizableApi:Z = false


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

    .line 43
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "com.android.window.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 44
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x23

    const/4 v4, 0x0

    if-lt v2, v3, :cond_12

    move v5, v0

    goto :goto_18

    :cond_12
    const-string v5, "app_compat_properties_api"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_18
    sput-boolean v5, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->appCompatPropertiesApi:Z

    if-lt v2, v3, :cond_1e

    move v5, v0

    goto :goto_24

    .line 45
    :cond_1e
    const-string v5, "density_390_api"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_24
    sput-boolean v5, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->density390Api:Z

    const/16 v5, 0x24

    if-lt v2, v5, :cond_2c

    move v6, v0

    goto :goto_32

    .line 46
    :cond_2c
    const-string v6, "vdm_force_app_universal_resizable_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_32
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->vdmForceAppUniversalResizableApi:Z

    if-lt v2, v5, :cond_38

    move v6, v0

    goto :goto_3e

    .line 47
    :cond_38
    const-string v6, "enable_desktop_windowing_app_to_web_education"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_3e
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->enableDesktopWindowingAppToWebEducation:Z

    .line 48
    const-string v6, "enable_require_movable_task_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->enableRequireMovableTaskApi:Z

    .line 49
    const-string v6, "enable_window_repositioning_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->enableWindowRepositioningApi:Z

    .line 50
    const-string v6, "exclude_caption_insets_opt_out_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->excludeCaptionInsetsOptOutApi:Z

    if-lt v2, v5, :cond_5c

    move v6, v0

    goto :goto_62

    .line 51
    :cond_5c
    const-string v6, "bal_additional_start_modes"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_62
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->balAdditionalStartModes:Z

    if-lt v2, v5, :cond_68

    move v6, v0

    goto :goto_6e

    .line 52
    :cond_68
    const-string v6, "bal_send_intent_with_options"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_6e
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->balSendIntentWithOptions:Z

    if-lt v2, v5, :cond_74

    move v6, v0

    goto :goto_7a

    .line 53
    :cond_74
    const-string v6, "bal_strict_mode_ro"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_7a
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->balStrictModeRo:Z

    if-lt v2, v5, :cond_80

    move v6, v0

    goto :goto_86

    .line 54
    :cond_80
    const-string v6, "multi_crop"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_86
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->multiCrop:Z

    if-lt v2, v5, :cond_8c

    move v6, v0

    goto :goto_92

    .line 55
    :cond_8c
    const-string v6, "predictive_back_priority_system_navigation_observer"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_92
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->predictiveBackPrioritySystemNavigationObserver:Z

    if-lt v2, v5, :cond_98

    move v6, v0

    goto :goto_9e

    .line 56
    :cond_98
    const-string v6, "predictive_back_swipe_edge_none_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_9e
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->predictiveBackSwipeEdgeNoneApi:Z

    if-lt v2, v5, :cond_a4

    move v6, v0

    goto :goto_aa

    .line 57
    :cond_a4
    const-string v6, "predictive_back_timestamp_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_aa
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->predictiveBackTimestampApi:Z

    if-lt v2, v3, :cond_b0

    move v6, v0

    goto :goto_b6

    .line 58
    :cond_b0
    const-string v6, "always_update_wallpaper_permission"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_b6
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->alwaysUpdateWallpaperPermission:Z

    .line 59
    const-string v6, "enable_interactive_picture_in_picture"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->enableInteractivePictureInPicture:Z

    if-lt v2, v5, :cond_c4

    move v6, v0

    goto :goto_ca

    .line 60
    :cond_c4
    const-string v6, "fix_hide_overlay_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_ca
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->fixHideOverlayApi:Z

    if-lt v2, v5, :cond_d0

    move v6, v0

    goto :goto_d6

    .line 61
    :cond_d0
    const-string v6, "jank_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_d6
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->jankApi:Z

    .line 62
    const-string v6, "mirror_surface_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->mirrorSurfaceApi:Z

    if-lt v2, v3, :cond_e4

    move v6, v0

    goto :goto_ea

    .line 63
    :cond_e4
    const-string v6, "screen_recording_callbacks"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_ea
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->screenRecordingCallbacks:Z

    .line 64
    const-string v6, "scvh_set_focusable_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->scvhSetFocusableApi:Z

    if-lt v2, v3, :cond_f8

    move v6, v0

    goto :goto_fe

    .line 65
    :cond_f8
    const-string v6, "sdk_desired_present_time"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_fe
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->sdkDesiredPresentTime:Z

    .line 66
    const-string v6, "deprecate_make_task_launch_behind"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->deprecateMakeTaskLaunchBehind:Z

    if-lt v2, v3, :cond_10c

    move v6, v0

    goto :goto_112

    .line 67
    :cond_10c
    const-string v6, "enforce_edge_to_edge"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_112
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->enforceEdgeToEdge:Z

    if-lt v2, v5, :cond_118

    move v6, v0

    goto :goto_11e

    .line 68
    :cond_118
    const-string v6, "predictive_back_system_override_callback"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_11e
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->predictiveBackSystemOverrideCallback:Z

    .line 69
    const-string v6, "assist_display_id_public"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->assistDisplayIdPublic:Z

    if-lt v2, v3, :cond_12c

    move v6, v0

    goto :goto_132

    .line 70
    :cond_12c
    const-string v6, "cover_display_opt_in"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_132
    sput-boolean v6, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->coverDisplayOptIn:Z

    if-lt v2, v5, :cond_138

    move v5, v0

    goto :goto_13e

    .line 71
    :cond_138
    const-string v5, "touch_pass_through_opt_in"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_13e
    sput-boolean v5, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->touchPassThroughOptIn:Z

    .line 72
    const-string v5, "untrusted_embedding_any_app_permission"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->untrustedEmbeddingAnyAppPermission:Z

    if-lt v2, v3, :cond_14c

    move v1, v0

    goto :goto_152

    .line 73
    :cond_14c
    const-string v2, "untrusted_embedding_state_sharing"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_152
    sput-boolean v1, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->untrustedEmbeddingStateSharing:Z
    :try_end_154
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_154} :catch_157
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_154} :catch_155

    goto :goto_168

    :catch_155
    move-exception v1

    goto :goto_159

    :catch_157
    move-exception v1

    goto :goto_161

    .line 80
    :goto_159
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_168

    .line 76
    :goto_161
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    :goto_168
    sput-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public alwaysUpdateWallpaperPermission()Z
    .registers 2

    .line 87
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 88
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 90
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->alwaysUpdateWallpaperPermission:Z

    return p0
.end method

.method public appCompatPropertiesApi()Z
    .registers 2

    .line 95
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 96
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 98
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->appCompatPropertiesApi:Z

    return p0
.end method

.method public assistDisplayIdPublic()Z
    .registers 2

    .line 103
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 104
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 106
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->assistDisplayIdPublic:Z

    return p0
.end method

.method public balAdditionalStartModes()Z
    .registers 2

    .line 111
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 112
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 114
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->balAdditionalStartModes:Z

    return p0
.end method

.method public balSendIntentWithOptions()Z
    .registers 2

    .line 119
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 120
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 122
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->balSendIntentWithOptions:Z

    return p0
.end method

.method public balStrictModeRo()Z
    .registers 2

    .line 127
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 128
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 130
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->balStrictModeRo:Z

    return p0
.end method

.method public coverDisplayOptIn()Z
    .registers 2

    .line 135
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 136
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 138
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->coverDisplayOptIn:Z

    return p0
.end method

.method public density390Api()Z
    .registers 2

    .line 143
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 144
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 146
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->density390Api:Z

    return p0
.end method

.method public deprecateMakeTaskLaunchBehind()Z
    .registers 2

    .line 151
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 152
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 154
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->deprecateMakeTaskLaunchBehind:Z

    return p0
.end method

.method public enableDesktopWindowingAppToWebEducation()Z
    .registers 2

    .line 159
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 160
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 162
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->enableDesktopWindowingAppToWebEducation:Z

    return p0
.end method

.method public enableInteractivePictureInPicture()Z
    .registers 2

    .line 167
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 168
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 170
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->enableInteractivePictureInPicture:Z

    return p0
.end method

.method public enableRequireMovableTaskApi()Z
    .registers 2

    .line 175
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 176
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 178
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->enableRequireMovableTaskApi:Z

    return p0
.end method

.method public enableWindowRepositioningApi()Z
    .registers 2

    .line 183
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 184
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 186
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->enableWindowRepositioningApi:Z

    return p0
.end method

.method public enforceEdgeToEdge()Z
    .registers 2

    .line 191
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 192
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 194
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->enforceEdgeToEdge:Z

    return p0
.end method

.method public excludeCaptionInsetsOptOutApi()Z
    .registers 2

    .line 199
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 200
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 202
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->excludeCaptionInsetsOptOutApi:Z

    return p0
.end method

.method public fixHideOverlayApi()Z
    .registers 2

    .line 207
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 208
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 210
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->fixHideOverlayApi:Z

    return p0
.end method

.method public jankApi()Z
    .registers 2

    .line 215
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 216
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 218
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->jankApi:Z

    return p0
.end method

.method public mirrorSurfaceApi()Z
    .registers 2

    .line 223
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 224
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 226
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->mirrorSurfaceApi:Z

    return p0
.end method

.method public multiCrop()Z
    .registers 2

    .line 231
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 232
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 234
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->multiCrop:Z

    return p0
.end method

.method public predictiveBackPrioritySystemNavigationObserver()Z
    .registers 2

    .line 239
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 240
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 242
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->predictiveBackPrioritySystemNavigationObserver:Z

    return p0
.end method

.method public predictiveBackSwipeEdgeNoneApi()Z
    .registers 2

    .line 247
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 248
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 250
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->predictiveBackSwipeEdgeNoneApi:Z

    return p0
.end method

.method public predictiveBackSystemOverrideCallback()Z
    .registers 2

    .line 255
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 256
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 258
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->predictiveBackSystemOverrideCallback:Z

    return p0
.end method

.method public predictiveBackTimestampApi()Z
    .registers 2

    .line 263
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 264
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 266
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->predictiveBackTimestampApi:Z

    return p0
.end method

.method public screenRecordingCallbacks()Z
    .registers 2

    .line 271
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 272
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 274
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->screenRecordingCallbacks:Z

    return p0
.end method

.method public scvhSetFocusableApi()Z
    .registers 2

    .line 279
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 280
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 282
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->scvhSetFocusableApi:Z

    return p0
.end method

.method public sdkDesiredPresentTime()Z
    .registers 2

    .line 287
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 288
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 290
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->sdkDesiredPresentTime:Z

    return p0
.end method

.method public touchPassThroughOptIn()Z
    .registers 2

    .line 295
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 296
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 298
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->touchPassThroughOptIn:Z

    return p0
.end method

.method public untrustedEmbeddingAnyAppPermission()Z
    .registers 2

    .line 303
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 304
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 306
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->untrustedEmbeddingAnyAppPermission:Z

    return p0
.end method

.method public untrustedEmbeddingStateSharing()Z
    .registers 2

    .line 311
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 312
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 314
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->untrustedEmbeddingStateSharing:Z

    return p0
.end method

.method public vdmForceAppUniversalResizableApi()Z
    .registers 2

    .line 319
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 320
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->init()V

    .line 322
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;->vdmForceAppUniversalResizableApi:Z

    return p0
.end method
