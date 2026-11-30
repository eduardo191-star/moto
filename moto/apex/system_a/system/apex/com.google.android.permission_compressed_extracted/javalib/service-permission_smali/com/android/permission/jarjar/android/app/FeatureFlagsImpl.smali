.class public final Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/app/FeatureFlags;


# static fields
.field private static apiMetricStyle:Z = false

.field private static apiNotificationActionCustom:Z = false

.field private static apiNotificationChip:Z = false

.field private static apiNotificationSemanticStyle:Z = false

.field private static apiProjectedExtender:Z = false

.field private static apiRichOngoing:Z = false

.field private static apiRichOngoingPermission:Z = false

.field private static apiTvextender:Z = false

.field private static appRestrictionsApi:Z = false

.field private static appStartInfo:Z = false

.field private static appStartInfoComponent:Z = false

.field private static bicClient:Z = false

.field private static bridgedNotifications:Z = false

.field private static categoryVoicemail:Z = false

.field private static deviceUnlockListener:Z = false

.field private static enableAnrWarningCallback:Z = false

.field private static enableDynamicIconsAndBadging:Z = false

.field private static enableMotionCues:Z = false

.field private static enablePipUiStateCallbackOnEntering:Z = false

.field private static enableTvImplicitEnterPipRestriction:Z = false

.field private static enforcePicTestmodeProtocol:Z = false

.field private static getBindingUidImportance:Z = false

.field private static getFreeMemoryV2:Z = false

.field private static hideStatusBarNotification:Z = false

.field private static includeAnrInfo:Z = false

.field private static introduceNewServiceOntimeoutCallback:Z = false

.field private static volatile isCached:Z = false

.field private static lifetimeExtensionRefactor:Z = false

.field private static liveWallpaperContentHandling:Z = false

.field private static modesApi:Z = false

.field private static modesUiTransit:Z = false

.field private static nmContextualDisplay:Z = false

.field private static nmSummarization:Z = false

.field private static nmSummarizationAll:Z = false

.field private static notificationChannelVibrationEffectApi:Z = false

.field private static notificationSemanticActionsForPlayback:Z = false

.field private static optInRichOngoing:Z = false

.field private static pinnerServiceClientApi:Z = false

.field private static preferSmallIcon:Z = false

.field private static statusbarApiShowPowerMenu:Z = false

.field private static systemTermsOfAddressEnabled:Z = false

.field private static uidImportanceListenerForUids:Z = false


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
    .registers 9

    .line 54
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.app"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 55
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x23

    const/4 v4, 0x0

    if-lt v2, v3, :cond_12

    move v5, v0

    goto :goto_18

    :cond_12
    const-string v5, "app_restrictions_api"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_18
    sput-boolean v5, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->appRestrictionsApi:Z

    if-lt v2, v3, :cond_1e

    move v5, v0

    goto :goto_24

    .line 56
    :cond_1e
    const-string v5, "get_binding_uid_importance"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_24
    sput-boolean v5, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->getBindingUidImportance:Z

    if-lt v2, v3, :cond_2a

    move v5, v0

    goto :goto_30

    .line 57
    :cond_2a
    const-string v5, "introduce_new_service_ontimeout_callback"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_30
    sput-boolean v5, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->introduceNewServiceOntimeoutCallback:Z

    const/16 v5, 0x24

    if-lt v2, v5, :cond_38

    move v6, v0

    goto :goto_3e

    .line 58
    :cond_38
    const-string v6, "uid_importance_listener_for_uids"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_3e
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->uidImportanceListenerForUids:Z

    if-lt v2, v3, :cond_44

    move v6, v0

    goto :goto_4a

    .line 59
    :cond_44
    const-string v6, "system_terms_of_address_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_4a
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->systemTermsOfAddressEnabled:Z

    if-lt v2, v3, :cond_50

    move v6, v0

    goto :goto_56

    .line 60
    :cond_50
    const-string v6, "enable_pip_ui_state_callback_on_entering"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_56
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enablePipUiStateCallbackOnEntering:Z

    .line 61
    const-string v6, "api_metric_style"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiMetricStyle:Z

    .line 62
    const-string v6, "api_notification_action_custom"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiNotificationActionCustom:Z

    .line 63
    const-string v6, "api_notification_chip"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiNotificationChip:Z

    .line 64
    const-string v6, "api_notification_semantic_style"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiNotificationSemanticStyle:Z

    .line 65
    const-string v6, "api_projected_extender"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiProjectedExtender:Z

    .line 66
    const-string v6, "bridged_notifications"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->bridgedNotifications:Z

    .line 67
    const-string v6, "nm_contextual_display"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->nmContextualDisplay:Z

    .line 68
    const-string v6, "nm_summarization_all"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->nmSummarizationAll:Z

    .line 69
    const-string v6, "notification_semantic_actions_for_playback"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->notificationSemanticActionsForPlayback:Z

    .line 70
    const-string v6, "prefer_small_icon"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->preferSmallIcon:Z

    if-lt v2, v3, :cond_ac

    move v6, v0

    goto :goto_b2

    .line 71
    :cond_ac
    const-string v6, "bic_client"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_b2
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->bicClient:Z

    .line 72
    const-string v6, "get_free_memory_v2"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->getFreeMemoryV2:Z

    if-lt v2, v3, :cond_c0

    move v6, v0

    goto :goto_c6

    .line 73
    :cond_c0
    const-string v6, "app_start_info"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_c6
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->appStartInfo:Z

    if-lt v2, v5, :cond_cc

    move v6, v0

    goto :goto_d2

    .line 74
    :cond_cc
    const-string v6, "app_start_info_component"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_d2
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->appStartInfoComponent:Z

    .line 75
    const-string v6, "enable_anr_warning_callback"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enableAnrWarningCallback:Z

    .line 76
    const-string v6, "enforce_pic_testmode_protocol"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enforcePicTestmodeProtocol:Z

    .line 77
    const-string v6, "include_anr_info"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->includeAnrInfo:Z

    if-lt v2, v3, :cond_f0

    move v6, v0

    goto :goto_f6

    .line 78
    :cond_f0
    const-string v6, "pinner_service_client_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_f6
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->pinnerServiceClientApi:Z

    if-lt v2, v5, :cond_fc

    move v6, v0

    goto :goto_102

    .line 79
    :cond_fc
    const-string v6, "api_rich_ongoing"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_102
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiRichOngoing:Z

    const v6, 0x36ee81

    if-lt v2, v5, :cond_117

    .line 80
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_117

    move v7, v0

    goto :goto_11d

    :catch_111
    move-exception v1

    goto/16 :goto_1dc

    :catch_114
    move-exception v1

    goto/16 :goto_1e4

    :cond_117
    const-string v7, "api_rich_ongoing_permission"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_11d
    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiRichOngoingPermission:Z

    if-lt v2, v3, :cond_123

    move v7, v0

    goto :goto_129

    .line 81
    :cond_123
    const-string v7, "api_tvextender"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_129
    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiTvextender:Z

    .line 82
    const-string v7, "enable_dynamic_icons_and_badging"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enableDynamicIconsAndBadging:Z

    .line 83
    const-string v7, "enable_motion_cues"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enableMotionCues:Z

    if-lt v2, v5, :cond_145

    .line 84
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_145

    move v7, v0

    goto :goto_14b

    :cond_145
    const-string v7, "hide_status_bar_notification"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_14b
    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->hideStatusBarNotification:Z

    if-lt v2, v5, :cond_151

    move v7, v0

    goto :goto_157

    .line 85
    :cond_151
    const-string v7, "lifetime_extension_refactor"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_157
    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->lifetimeExtensionRefactor:Z

    if-lt v2, v5, :cond_15d

    move v7, v0

    goto :goto_163

    .line 86
    :cond_15d
    const-string v7, "live_wallpaper_content_handling"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_163
    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->liveWallpaperContentHandling:Z

    if-lt v2, v3, :cond_169

    move v7, v0

    goto :goto_16f

    .line 87
    :cond_169
    const-string v7, "modes_api"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_16f
    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->modesApi:Z

    .line 88
    const-string v7, "modes_ui_transit"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->modesUiTransit:Z

    if-lt v2, v5, :cond_183

    .line 89
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_183

    move v7, v0

    goto :goto_189

    :cond_183
    const-string v7, "nm_summarization"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_189
    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->nmSummarization:Z

    if-lt v2, v3, :cond_18f

    move v7, v0

    goto :goto_195

    .line 90
    :cond_18f
    const-string v7, "notification_channel_vibration_effect_api"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_195
    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->notificationChannelVibrationEffectApi:Z

    if-lt v2, v5, :cond_1a1

    .line 91
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_1a1

    move v7, v0

    goto :goto_1a7

    :cond_1a1
    const-string v7, "opt_in_rich_ongoing"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1a7
    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->optInRichOngoing:Z

    .line 92
    const-string v7, "statusbar_api_show_power_menu"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->statusbarApiShowPowerMenu:Z

    if-lt v2, v5, :cond_1b5

    move v7, v0

    goto :goto_1bb

    .line 93
    :cond_1b5
    const-string v7, "enable_tv_implicit_enter_pip_restriction"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1bb
    sput-boolean v7, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enableTvImplicitEnterPipRestriction:Z

    if-lt v2, v5, :cond_1c7

    .line 94
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v5

    if-lt v5, v6, :cond_1c7

    move v5, v0

    goto :goto_1cd

    :cond_1c7
    const-string v5, "device_unlock_listener"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_1cd
    sput-boolean v5, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->deviceUnlockListener:Z

    if-lt v2, v3, :cond_1d3

    move v1, v0

    goto :goto_1d9

    .line 95
    :cond_1d3
    const-string v2, "category_voicemail"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_1d9
    sput-boolean v1, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->categoryVoicemail:Z
    :try_end_1db
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1db} :catch_114
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_1db} :catch_111

    goto :goto_1eb

    .line 102
    :goto_1dc
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1eb

    .line 98
    :goto_1e4
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    :goto_1eb
    sput-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public apiMetricStyle()Z
    .registers 2

    .line 109
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 110
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 112
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiMetricStyle:Z

    return p0
.end method

.method public apiNotificationActionCustom()Z
    .registers 2

    .line 117
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 118
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 120
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiNotificationActionCustom:Z

    return p0
.end method

.method public apiNotificationChip()Z
    .registers 2

    .line 125
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 126
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 128
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiNotificationChip:Z

    return p0
.end method

.method public apiNotificationSemanticStyle()Z
    .registers 2

    .line 133
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 134
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 136
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiNotificationSemanticStyle:Z

    return p0
.end method

.method public apiProjectedExtender()Z
    .registers 2

    .line 141
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 142
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 144
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiProjectedExtender:Z

    return p0
.end method

.method public apiRichOngoing()Z
    .registers 2

    .line 149
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 150
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 152
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiRichOngoing:Z

    return p0
.end method

.method public apiRichOngoingPermission()Z
    .registers 2

    .line 157
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 158
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 160
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiRichOngoingPermission:Z

    return p0
.end method

.method public apiTvextender()Z
    .registers 2

    .line 165
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 166
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 168
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->apiTvextender:Z

    return p0
.end method

.method public appRestrictionsApi()Z
    .registers 2

    .line 173
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 174
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 176
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->appRestrictionsApi:Z

    return p0
.end method

.method public appStartInfo()Z
    .registers 2

    .line 181
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 182
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 184
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->appStartInfo:Z

    return p0
.end method

.method public appStartInfoComponent()Z
    .registers 2

    .line 189
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 190
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 192
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->appStartInfoComponent:Z

    return p0
.end method

.method public bicClient()Z
    .registers 2

    .line 197
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 198
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 200
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->bicClient:Z

    return p0
.end method

.method public bridgedNotifications()Z
    .registers 2

    .line 205
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 206
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 208
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->bridgedNotifications:Z

    return p0
.end method

.method public categoryVoicemail()Z
    .registers 2

    .line 213
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 214
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 216
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->categoryVoicemail:Z

    return p0
.end method

.method public deviceUnlockListener()Z
    .registers 2

    .line 221
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 222
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 224
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->deviceUnlockListener:Z

    return p0
.end method

.method public enableAnrWarningCallback()Z
    .registers 2

    .line 229
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 230
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 232
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enableAnrWarningCallback:Z

    return p0
.end method

.method public enableDynamicIconsAndBadging()Z
    .registers 2

    .line 237
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 238
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 240
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enableDynamicIconsAndBadging:Z

    return p0
.end method

.method public enableMotionCues()Z
    .registers 2

    .line 245
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 246
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 248
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enableMotionCues:Z

    return p0
.end method

.method public enablePipUiStateCallbackOnEntering()Z
    .registers 2

    .line 253
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 254
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 256
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enablePipUiStateCallbackOnEntering:Z

    return p0
.end method

.method public enableTvImplicitEnterPipRestriction()Z
    .registers 2

    .line 261
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 262
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 264
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enableTvImplicitEnterPipRestriction:Z

    return p0
.end method

.method public enforcePicTestmodeProtocol()Z
    .registers 2

    .line 269
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 270
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 272
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->enforcePicTestmodeProtocol:Z

    return p0
.end method

.method public getBindingUidImportance()Z
    .registers 2

    .line 277
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 278
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 280
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->getBindingUidImportance:Z

    return p0
.end method

.method public getFreeMemoryV2()Z
    .registers 2

    .line 285
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 286
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 288
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->getFreeMemoryV2:Z

    return p0
.end method

.method public hideStatusBarNotification()Z
    .registers 2

    .line 293
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 294
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 296
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->hideStatusBarNotification:Z

    return p0
.end method

.method public includeAnrInfo()Z
    .registers 2

    .line 301
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 302
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 304
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->includeAnrInfo:Z

    return p0
.end method

.method public introduceNewServiceOntimeoutCallback()Z
    .registers 2

    .line 309
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 310
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 312
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->introduceNewServiceOntimeoutCallback:Z

    return p0
.end method

.method public lifetimeExtensionRefactor()Z
    .registers 2

    .line 317
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 318
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 320
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->lifetimeExtensionRefactor:Z

    return p0
.end method

.method public liveWallpaperContentHandling()Z
    .registers 2

    .line 325
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 326
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 328
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->liveWallpaperContentHandling:Z

    return p0
.end method

.method public modesApi()Z
    .registers 2

    .line 333
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 334
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 336
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->modesApi:Z

    return p0
.end method

.method public modesUiTransit()Z
    .registers 2

    .line 341
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 342
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 344
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->modesUiTransit:Z

    return p0
.end method

.method public nmContextualDisplay()Z
    .registers 2

    .line 349
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 350
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 352
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->nmContextualDisplay:Z

    return p0
.end method

.method public nmSummarization()Z
    .registers 2

    .line 357
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 358
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 360
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->nmSummarization:Z

    return p0
.end method

.method public nmSummarizationAll()Z
    .registers 2

    .line 365
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 366
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 368
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->nmSummarizationAll:Z

    return p0
.end method

.method public notificationChannelVibrationEffectApi()Z
    .registers 2

    .line 373
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 374
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 376
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->notificationChannelVibrationEffectApi:Z

    return p0
.end method

.method public notificationSemanticActionsForPlayback()Z
    .registers 2

    .line 381
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 382
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 384
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->notificationSemanticActionsForPlayback:Z

    return p0
.end method

.method public optInRichOngoing()Z
    .registers 2

    .line 389
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 390
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 392
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->optInRichOngoing:Z

    return p0
.end method

.method public pinnerServiceClientApi()Z
    .registers 2

    .line 397
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 398
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 400
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->pinnerServiceClientApi:Z

    return p0
.end method

.method public preferSmallIcon()Z
    .registers 2

    .line 405
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 406
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 408
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->preferSmallIcon:Z

    return p0
.end method

.method public statusbarApiShowPowerMenu()Z
    .registers 2

    .line 413
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 414
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 416
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->statusbarApiShowPowerMenu:Z

    return p0
.end method

.method public systemTermsOfAddressEnabled()Z
    .registers 2

    .line 421
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 422
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 424
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->systemTermsOfAddressEnabled:Z

    return p0
.end method

.method public uidImportanceListenerForUids()Z
    .registers 2

    .line 429
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 430
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->init()V

    .line 432
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl;->uidImportanceListenerForUids:Z

    return p0
.end method
