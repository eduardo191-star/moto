.class public final Lcom/android/permission/jarjar/android/app/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags; = null

.field public static final FLAG_API_METRIC_STYLE:Ljava/lang/String; = "android.app.api_metric_style"

.field public static final FLAG_API_NOTIFICATION_ACTION_CUSTOM:Ljava/lang/String; = "android.app.api_notification_action_custom"

.field public static final FLAG_API_NOTIFICATION_CHIP:Ljava/lang/String; = "android.app.api_notification_chip"

.field public static final FLAG_API_NOTIFICATION_SEMANTIC_STYLE:Ljava/lang/String; = "android.app.api_notification_semantic_style"

.field public static final FLAG_API_PROJECTED_EXTENDER:Ljava/lang/String; = "android.app.api_projected_extender"

.field public static final FLAG_API_RICH_ONGOING:Ljava/lang/String; = "android.app.api_rich_ongoing"

.field public static final FLAG_API_RICH_ONGOING_PERMISSION:Ljava/lang/String; = "android.app.api_rich_ongoing_permission"

.field public static final FLAG_API_TVEXTENDER:Ljava/lang/String; = "android.app.api_tvextender"

.field public static final FLAG_APP_RESTRICTIONS_API:Ljava/lang/String; = "android.app.app_restrictions_api"

.field public static final FLAG_APP_START_INFO:Ljava/lang/String; = "android.app.app_start_info"

.field public static final FLAG_APP_START_INFO_COMPONENT:Ljava/lang/String; = "android.app.app_start_info_component"

.field public static final FLAG_BIC_CLIENT:Ljava/lang/String; = "android.app.bic_client"

.field public static final FLAG_BRIDGED_NOTIFICATIONS:Ljava/lang/String; = "android.app.bridged_notifications"

.field public static final FLAG_CATEGORY_VOICEMAIL:Ljava/lang/String; = "android.app.category_voicemail"

.field public static final FLAG_DEVICE_UNLOCK_LISTENER:Ljava/lang/String; = "android.app.device_unlock_listener"

.field public static final FLAG_ENABLE_ANR_WARNING_CALLBACK:Ljava/lang/String; = "android.app.enable_anr_warning_callback"

.field public static final FLAG_ENABLE_DYNAMIC_ICONS_AND_BADGING:Ljava/lang/String; = "android.app.enable_dynamic_icons_and_badging"

.field public static final FLAG_ENABLE_MOTION_CUES:Ljava/lang/String; = "android.app.enable_motion_cues"

.field public static final FLAG_ENABLE_PIP_UI_STATE_CALLBACK_ON_ENTERING:Ljava/lang/String; = "android.app.enable_pip_ui_state_callback_on_entering"

.field public static final FLAG_ENABLE_TV_IMPLICIT_ENTER_PIP_RESTRICTION:Ljava/lang/String; = "android.app.enable_tv_implicit_enter_pip_restriction"

.field public static final FLAG_ENFORCE_PIC_TESTMODE_PROTOCOL:Ljava/lang/String; = "android.app.enforce_pic_testmode_protocol"

.field public static final FLAG_GET_BINDING_UID_IMPORTANCE:Ljava/lang/String; = "android.app.get_binding_uid_importance"

.field public static final FLAG_GET_FREE_MEMORY_V2:Ljava/lang/String; = "android.app.get_free_memory_v2"

.field public static final FLAG_HIDE_STATUS_BAR_NOTIFICATION:Ljava/lang/String; = "android.app.hide_status_bar_notification"

.field public static final FLAG_INCLUDE_ANR_INFO:Ljava/lang/String; = "android.app.include_anr_info"

.field public static final FLAG_INTRODUCE_NEW_SERVICE_ONTIMEOUT_CALLBACK:Ljava/lang/String; = "android.app.introduce_new_service_ontimeout_callback"

.field public static final FLAG_LIFETIME_EXTENSION_REFACTOR:Ljava/lang/String; = "android.app.lifetime_extension_refactor"

.field public static final FLAG_LIVE_WALLPAPER_CONTENT_HANDLING:Ljava/lang/String; = "android.app.live_wallpaper_content_handling"

.field public static final FLAG_MODES_API:Ljava/lang/String; = "android.app.modes_api"

.field public static final FLAG_MODES_UI_TRANSIT:Ljava/lang/String; = "android.app.modes_ui_transit"

.field public static final FLAG_NM_CONTEXTUAL_DISPLAY:Ljava/lang/String; = "android.app.nm_contextual_display"

.field public static final FLAG_NM_SUMMARIZATION:Ljava/lang/String; = "android.app.nm_summarization"

.field public static final FLAG_NM_SUMMARIZATION_ALL:Ljava/lang/String; = "android.app.nm_summarization_all"

.field public static final FLAG_NOTIFICATION_CHANNEL_VIBRATION_EFFECT_API:Ljava/lang/String; = "android.app.notification_channel_vibration_effect_api"

.field public static final FLAG_NOTIFICATION_SEMANTIC_ACTIONS_FOR_PLAYBACK:Ljava/lang/String; = "android.app.notification_semantic_actions_for_playback"

.field public static final FLAG_OPT_IN_RICH_ONGOING:Ljava/lang/String; = "android.app.opt_in_rich_ongoing"

.field public static final FLAG_PINNER_SERVICE_CLIENT_API:Ljava/lang/String; = "android.app.pinner_service_client_api"

.field public static final FLAG_PREFER_SMALL_ICON:Ljava/lang/String; = "android.app.prefer_small_icon"

.field public static final FLAG_STATUSBAR_API_SHOW_POWER_MENU:Ljava/lang/String; = "android.app.statusbar_api_show_power_menu"

.field public static final FLAG_SYSTEM_TERMS_OF_ADDRESS_ENABLED:Ljava/lang/String; = "android.app.system_terms_of_address_enabled"

.field public static final FLAG_UID_IMPORTANCE_LISTENER_FOR_UIDS:Ljava/lang/String; = "android.app.uid_importance_listener_for_uids"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 323
    new-instance v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apiMetricStyle()Z
    .registers 1

    .line 91
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->apiMetricStyle()Z

    move-result v0

    return v0
.end method

.method public static apiNotificationActionCustom()Z
    .registers 1

    .line 95
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->apiNotificationActionCustom()Z

    move-result v0

    return v0
.end method

.method public static apiNotificationChip()Z
    .registers 1

    .line 99
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->apiNotificationChip()Z

    move-result v0

    return v0
.end method

.method public static apiNotificationSemanticStyle()Z
    .registers 1

    .line 103
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->apiNotificationSemanticStyle()Z

    move-result v0

    return v0
.end method

.method public static apiProjectedExtender()Z
    .registers 1

    .line 107
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->apiProjectedExtender()Z

    move-result v0

    return v0
.end method

.method public static apiRichOngoing()Z
    .registers 2

    .line 111
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 114
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->apiRichOngoing()Z

    move-result v0

    return v0
.end method

.method public static apiRichOngoingPermission()Z
    .registers 2

    .line 118
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 121
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->apiRichOngoingPermission()Z

    move-result v0

    return v0
.end method

.method public static apiTvextender()Z
    .registers 2

    .line 125
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 128
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->apiTvextender()Z

    move-result v0

    return v0
.end method

.method public static appRestrictionsApi()Z
    .registers 2

    .line 132
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 135
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->appRestrictionsApi()Z

    move-result v0

    return v0
.end method

.method public static appStartInfo()Z
    .registers 2

    .line 139
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 142
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->appStartInfo()Z

    move-result v0

    return v0
.end method

.method public static appStartInfoComponent()Z
    .registers 2

    .line 146
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 149
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->appStartInfoComponent()Z

    move-result v0

    return v0
.end method

.method public static bicClient()Z
    .registers 2

    .line 153
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 156
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->bicClient()Z

    move-result v0

    return v0
.end method

.method public static bridgedNotifications()Z
    .registers 1

    .line 160
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->bridgedNotifications()Z

    move-result v0

    return v0
.end method

.method public static categoryVoicemail()Z
    .registers 2

    .line 164
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 167
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->categoryVoicemail()Z

    move-result v0

    return v0
.end method

.method public static deviceUnlockListener()Z
    .registers 2

    .line 171
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 174
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->deviceUnlockListener()Z

    move-result v0

    return v0
.end method

.method public static enableAnrWarningCallback()Z
    .registers 1

    .line 178
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->enableAnrWarningCallback()Z

    move-result v0

    return v0
.end method

.method public static enableDynamicIconsAndBadging()Z
    .registers 1

    .line 182
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->enableDynamicIconsAndBadging()Z

    move-result v0

    return v0
.end method

.method public static enableMotionCues()Z
    .registers 1

    .line 186
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->enableMotionCues()Z

    move-result v0

    return v0
.end method

.method public static enablePipUiStateCallbackOnEntering()Z
    .registers 2

    .line 190
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 193
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->enablePipUiStateCallbackOnEntering()Z

    move-result v0

    return v0
.end method

.method public static enableTvImplicitEnterPipRestriction()Z
    .registers 2

    .line 197
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 200
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->enableTvImplicitEnterPipRestriction()Z

    move-result v0

    return v0
.end method

.method public static enforcePicTestmodeProtocol()Z
    .registers 1

    .line 204
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->enforcePicTestmodeProtocol()Z

    move-result v0

    return v0
.end method

.method public static getBindingUidImportance()Z
    .registers 2

    .line 208
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 211
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->getBindingUidImportance()Z

    move-result v0

    return v0
.end method

.method public static getFreeMemoryV2()Z
    .registers 1

    .line 215
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->getFreeMemoryV2()Z

    move-result v0

    return v0
.end method

.method public static hideStatusBarNotification()Z
    .registers 2

    .line 219
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 222
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->hideStatusBarNotification()Z

    move-result v0

    return v0
.end method

.method public static includeAnrInfo()Z
    .registers 1

    .line 226
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->includeAnrInfo()Z

    move-result v0

    return v0
.end method

.method public static introduceNewServiceOntimeoutCallback()Z
    .registers 2

    .line 230
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 233
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->introduceNewServiceOntimeoutCallback()Z

    move-result v0

    return v0
.end method

.method public static lifetimeExtensionRefactor()Z
    .registers 2

    .line 237
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 240
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->lifetimeExtensionRefactor()Z

    move-result v0

    return v0
.end method

.method public static liveWallpaperContentHandling()Z
    .registers 2

    .line 244
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 247
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->liveWallpaperContentHandling()Z

    move-result v0

    return v0
.end method

.method public static modesApi()Z
    .registers 2

    .line 251
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 254
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->modesApi()Z

    move-result v0

    return v0
.end method

.method public static modesUiTransit()Z
    .registers 1

    .line 258
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->modesUiTransit()Z

    move-result v0

    return v0
.end method

.method public static nmContextualDisplay()Z
    .registers 1

    .line 262
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->nmContextualDisplay()Z

    move-result v0

    return v0
.end method

.method public static nmSummarization()Z
    .registers 2

    .line 266
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 269
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->nmSummarization()Z

    move-result v0

    return v0
.end method

.method public static nmSummarizationAll()Z
    .registers 1

    .line 273
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->nmSummarizationAll()Z

    move-result v0

    return v0
.end method

.method public static notificationChannelVibrationEffectApi()Z
    .registers 2

    .line 277
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 280
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->notificationChannelVibrationEffectApi()Z

    move-result v0

    return v0
.end method

.method public static notificationSemanticActionsForPlayback()Z
    .registers 1

    .line 284
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->notificationSemanticActionsForPlayback()Z

    move-result v0

    return v0
.end method

.method public static optInRichOngoing()Z
    .registers 2

    .line 288
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 291
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->optInRichOngoing()Z

    move-result v0

    return v0
.end method

.method public static pinnerServiceClientApi()Z
    .registers 2

    .line 295
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 298
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->pinnerServiceClientApi()Z

    move-result v0

    return v0
.end method

.method public static preferSmallIcon()Z
    .registers 1

    .line 302
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->preferSmallIcon()Z

    move-result v0

    return v0
.end method

.method public static statusbarApiShowPowerMenu()Z
    .registers 1

    .line 306
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->statusbarApiShowPowerMenu()Z

    move-result v0

    return v0
.end method

.method public static systemTermsOfAddressEnabled()Z
    .registers 2

    .line 310
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 313
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->systemTermsOfAddressEnabled()Z

    move-result v0

    return v0
.end method

.method public static uidImportanceListenerForUids()Z
    .registers 2

    .line 317
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 320
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/FeatureFlags;->uidImportanceListenerForUids()Z

    move-result v0

    return v0
.end method
