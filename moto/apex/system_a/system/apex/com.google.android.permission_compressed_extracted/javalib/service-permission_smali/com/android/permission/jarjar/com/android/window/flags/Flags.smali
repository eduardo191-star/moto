.class public final Lcom/android/permission/jarjar/com/android/window/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags; = null

.field public static final FLAG_ALWAYS_UPDATE_WALLPAPER_PERMISSION:Ljava/lang/String; = "com.android.window.flags.always_update_wallpaper_permission"

.field public static final FLAG_APP_COMPAT_PROPERTIES_API:Ljava/lang/String; = "com.android.window.flags.app_compat_properties_api"

.field public static final FLAG_ASSIST_DISPLAY_ID_PUBLIC:Ljava/lang/String; = "com.android.window.flags.assist_display_id_public"

.field public static final FLAG_BAL_ADDITIONAL_START_MODES:Ljava/lang/String; = "com.android.window.flags.bal_additional_start_modes"

.field public static final FLAG_BAL_SEND_INTENT_WITH_OPTIONS:Ljava/lang/String; = "com.android.window.flags.bal_send_intent_with_options"

.field public static final FLAG_BAL_STRICT_MODE_RO:Ljava/lang/String; = "com.android.window.flags.bal_strict_mode_ro"

.field public static final FLAG_COVER_DISPLAY_OPT_IN:Ljava/lang/String; = "com.android.window.flags.cover_display_opt_in"

.field public static final FLAG_DENSITY_390_API:Ljava/lang/String; = "com.android.window.flags.density_390_api"

.field public static final FLAG_DEPRECATE_MAKE_TASK_LAUNCH_BEHIND:Ljava/lang/String; = "com.android.window.flags.deprecate_make_task_launch_behind"

.field public static final FLAG_ENABLE_DESKTOP_WINDOWING_APP_TO_WEB_EDUCATION:Ljava/lang/String; = "com.android.window.flags.enable_desktop_windowing_app_to_web_education"

.field public static final FLAG_ENABLE_INTERACTIVE_PICTURE_IN_PICTURE:Ljava/lang/String; = "com.android.window.flags.enable_interactive_picture_in_picture"

.field public static final FLAG_ENABLE_REQUIRE_MOVABLE_TASK_API:Ljava/lang/String; = "com.android.window.flags.enable_require_movable_task_api"

.field public static final FLAG_ENABLE_WINDOW_REPOSITIONING_API:Ljava/lang/String; = "com.android.window.flags.enable_window_repositioning_api"

.field public static final FLAG_ENFORCE_EDGE_TO_EDGE:Ljava/lang/String; = "com.android.window.flags.enforce_edge_to_edge"

.field public static final FLAG_EXCLUDE_CAPTION_INSETS_OPT_OUT_API:Ljava/lang/String; = "com.android.window.flags.exclude_caption_insets_opt_out_api"

.field public static final FLAG_FIX_HIDE_OVERLAY_API:Ljava/lang/String; = "com.android.window.flags.fix_hide_overlay_api"

.field public static final FLAG_JANK_API:Ljava/lang/String; = "com.android.window.flags.jank_api"

.field public static final FLAG_MIRROR_SURFACE_API:Ljava/lang/String; = "com.android.window.flags.mirror_surface_api"

.field public static final FLAG_MULTI_CROP:Ljava/lang/String; = "com.android.window.flags.multi_crop"

.field public static final FLAG_PREDICTIVE_BACK_PRIORITY_SYSTEM_NAVIGATION_OBSERVER:Ljava/lang/String; = "com.android.window.flags.predictive_back_priority_system_navigation_observer"

.field public static final FLAG_PREDICTIVE_BACK_SWIPE_EDGE_NONE_API:Ljava/lang/String; = "com.android.window.flags.predictive_back_swipe_edge_none_api"

.field public static final FLAG_PREDICTIVE_BACK_SYSTEM_OVERRIDE_CALLBACK:Ljava/lang/String; = "com.android.window.flags.predictive_back_system_override_callback"

.field public static final FLAG_PREDICTIVE_BACK_TIMESTAMP_API:Ljava/lang/String; = "com.android.window.flags.predictive_back_timestamp_api"

.field public static final FLAG_SCREEN_RECORDING_CALLBACKS:Ljava/lang/String; = "com.android.window.flags.screen_recording_callbacks"

.field public static final FLAG_SCVH_SET_FOCUSABLE_API:Ljava/lang/String; = "com.android.window.flags.scvh_set_focusable_api"

.field public static final FLAG_SDK_DESIRED_PRESENT_TIME:Ljava/lang/String; = "com.android.window.flags.sdk_desired_present_time"

.field public static final FLAG_TOUCH_PASS_THROUGH_OPT_IN:Ljava/lang/String; = "com.android.window.flags.touch_pass_through_opt_in"

.field public static final FLAG_UNTRUSTED_EMBEDDING_ANY_APP_PERMISSION:Ljava/lang/String; = "com.android.window.flags.untrusted_embedding_any_app_permission"

.field public static final FLAG_UNTRUSTED_EMBEDDING_STATE_SHARING:Ljava/lang/String; = "com.android.window.flags.untrusted_embedding_state_sharing"

.field public static final FLAG_VDM_FORCE_APP_UNIVERSAL_RESIZABLE_API:Ljava/lang/String; = "com.android.window.flags.vdm_force_app_universal_resizable_api"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 251
    new-instance v0, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static alwaysUpdateWallpaperPermission()Z
    .registers 2

    .line 69
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 72
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->alwaysUpdateWallpaperPermission()Z

    move-result v0

    return v0
.end method

.method public static appCompatPropertiesApi()Z
    .registers 2

    .line 76
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 79
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->appCompatPropertiesApi()Z

    move-result v0

    return v0
.end method

.method public static assistDisplayIdPublic()Z
    .registers 1

    .line 83
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->assistDisplayIdPublic()Z

    move-result v0

    return v0
.end method

.method public static balAdditionalStartModes()Z
    .registers 2

    .line 87
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 90
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->balAdditionalStartModes()Z

    move-result v0

    return v0
.end method

.method public static balSendIntentWithOptions()Z
    .registers 2

    .line 94
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 97
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->balSendIntentWithOptions()Z

    move-result v0

    return v0
.end method

.method public static balStrictModeRo()Z
    .registers 2

    .line 101
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 104
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->balStrictModeRo()Z

    move-result v0

    return v0
.end method

.method public static coverDisplayOptIn()Z
    .registers 2

    .line 108
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 111
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->coverDisplayOptIn()Z

    move-result v0

    return v0
.end method

.method public static density390Api()Z
    .registers 2

    .line 115
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 118
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->density390Api()Z

    move-result v0

    return v0
.end method

.method public static deprecateMakeTaskLaunchBehind()Z
    .registers 1

    .line 122
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->deprecateMakeTaskLaunchBehind()Z

    move-result v0

    return v0
.end method

.method public static enableDesktopWindowingAppToWebEducation()Z
    .registers 2

    .line 126
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 129
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->enableDesktopWindowingAppToWebEducation()Z

    move-result v0

    return v0
.end method

.method public static enableInteractivePictureInPicture()Z
    .registers 1

    .line 133
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->enableInteractivePictureInPicture()Z

    move-result v0

    return v0
.end method

.method public static enableRequireMovableTaskApi()Z
    .registers 1

    .line 137
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->enableRequireMovableTaskApi()Z

    move-result v0

    return v0
.end method

.method public static enableWindowRepositioningApi()Z
    .registers 1

    .line 141
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->enableWindowRepositioningApi()Z

    move-result v0

    return v0
.end method

.method public static enforceEdgeToEdge()Z
    .registers 2

    .line 145
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 148
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->enforceEdgeToEdge()Z

    move-result v0

    return v0
.end method

.method public static excludeCaptionInsetsOptOutApi()Z
    .registers 1

    .line 152
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->excludeCaptionInsetsOptOutApi()Z

    move-result v0

    return v0
.end method

.method public static fixHideOverlayApi()Z
    .registers 2

    .line 156
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 159
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->fixHideOverlayApi()Z

    move-result v0

    return v0
.end method

.method public static jankApi()Z
    .registers 2

    .line 163
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 166
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->jankApi()Z

    move-result v0

    return v0
.end method

.method public static mirrorSurfaceApi()Z
    .registers 1

    .line 170
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->mirrorSurfaceApi()Z

    move-result v0

    return v0
.end method

.method public static multiCrop()Z
    .registers 2

    .line 174
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 177
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->multiCrop()Z

    move-result v0

    return v0
.end method

.method public static predictiveBackPrioritySystemNavigationObserver()Z
    .registers 2

    .line 181
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 184
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->predictiveBackPrioritySystemNavigationObserver()Z

    move-result v0

    return v0
.end method

.method public static predictiveBackSwipeEdgeNoneApi()Z
    .registers 2

    .line 188
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 191
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->predictiveBackSwipeEdgeNoneApi()Z

    move-result v0

    return v0
.end method

.method public static predictiveBackSystemOverrideCallback()Z
    .registers 2

    .line 195
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 198
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->predictiveBackSystemOverrideCallback()Z

    move-result v0

    return v0
.end method

.method public static predictiveBackTimestampApi()Z
    .registers 2

    .line 202
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 205
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->predictiveBackTimestampApi()Z

    move-result v0

    return v0
.end method

.method public static screenRecordingCallbacks()Z
    .registers 2

    .line 209
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 212
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->screenRecordingCallbacks()Z

    move-result v0

    return v0
.end method

.method public static scvhSetFocusableApi()Z
    .registers 1

    .line 216
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->scvhSetFocusableApi()Z

    move-result v0

    return v0
.end method

.method public static sdkDesiredPresentTime()Z
    .registers 2

    .line 220
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 223
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->sdkDesiredPresentTime()Z

    move-result v0

    return v0
.end method

.method public static touchPassThroughOptIn()Z
    .registers 2

    .line 227
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 230
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->touchPassThroughOptIn()Z

    move-result v0

    return v0
.end method

.method public static untrustedEmbeddingAnyAppPermission()Z
    .registers 1

    .line 234
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->untrustedEmbeddingAnyAppPermission()Z

    move-result v0

    return v0
.end method

.method public static untrustedEmbeddingStateSharing()Z
    .registers 2

    .line 238
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 241
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->untrustedEmbeddingStateSharing()Z

    move-result v0

    return v0
.end method

.method public static vdmForceAppUniversalResizableApi()Z
    .registers 2

    .line 245
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 248
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/window/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/window/flags/FeatureFlags;->vdmForceAppUniversalResizableApi()Z

    move-result v0

    return v0
.end method
