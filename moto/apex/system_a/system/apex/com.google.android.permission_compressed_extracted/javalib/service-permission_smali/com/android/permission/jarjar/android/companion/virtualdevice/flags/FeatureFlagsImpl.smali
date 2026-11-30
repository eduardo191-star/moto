.class public final Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;


# static fields
.field private static activityControlApi:Z = false

.field private static cameraMultipleInputStreams:Z = false

.field private static defaultDeviceCameraAccessPolicy:Z = false

.field private static deviceAwareDisplayPower:Z = false

.field private static deviceAwareTouchMode:Z = false

.field private static deviceAwareUiMode:Z = false

.field private static enableLimitedVdmRole:Z = false

.field private static volatile isCached:Z = false

.field private static notificationsForDeviceStreaming:Z = false

.field private static statusBarAndInsets:Z = false

.field private static vdmMirrorDisplayPermission:Z = false

.field private static viewconfigurationApis:Z = false

.field private static virtualCameraMetadata:Z = false

.field private static virtualCameraOnOpen:Z = false

.field private static virtualCameraSupportApi:Z = false

.field private static virtualDisplayInsets:Z = false

.field private static virtualDisplayRotationApi:Z = false

.field private static virtualRotary:Z = false

.field private static virtualSensorAdditionalInfo:Z = false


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

    .line 31
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.companion.virtualdevice.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 32
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x24

    const/4 v4, 0x0

    if-lt v2, v3, :cond_12

    move v5, v0

    goto :goto_18

    :cond_12
    const-string v5, "activity_control_api"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_18
    sput-boolean v5, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->activityControlApi:Z

    .line 33
    const-string v5, "camera_multiple_input_streams"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->cameraMultipleInputStreams:Z

    if-lt v2, v3, :cond_26

    move v5, v0

    goto :goto_2c

    .line 34
    :cond_26
    const-string v5, "default_device_camera_access_policy"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_2c
    sput-boolean v5, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->defaultDeviceCameraAccessPolicy:Z

    if-lt v2, v3, :cond_32

    move v5, v0

    goto :goto_38

    .line 35
    :cond_32
    const-string v5, "device_aware_display_power"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_38
    sput-boolean v5, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->deviceAwareDisplayPower:Z

    .line 36
    const-string v5, "device_aware_touch_mode"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->deviceAwareTouchMode:Z

    .line 37
    const-string v5, "device_aware_ui_mode"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->deviceAwareUiMode:Z

    .line 38
    const-string v5, "enable_limited_vdm_role"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->enableLimitedVdmRole:Z

    if-lt v2, v3, :cond_56

    move v5, v0

    goto :goto_5c

    .line 39
    :cond_56
    const-string v5, "notifications_for_device_streaming"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_5c
    sput-boolean v5, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->notificationsForDeviceStreaming:Z

    if-lt v2, v3, :cond_62

    move v5, v0

    goto :goto_68

    .line 40
    :cond_62
    const-string v5, "status_bar_and_insets"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_68
    sput-boolean v5, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->statusBarAndInsets:Z

    .line 41
    const-string v5, "vdm_mirror_display_permission"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->vdmMirrorDisplayPermission:Z

    const v5, 0x36ee81

    if-lt v2, v3, :cond_85

    .line 42
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v5, :cond_85

    move v6, v0

    goto :goto_8b

    :catch_7f
    move-exception v1

    goto/16 :goto_f0

    :catch_82
    move-exception v1

    goto/16 :goto_f8

    :cond_85
    const-string v6, "viewconfiguration_apis"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_8b
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->viewconfigurationApis:Z

    if-lt v2, v3, :cond_97

    .line 43
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v5, :cond_97

    move v6, v0

    goto :goto_9d

    :cond_97
    const-string v6, "virtual_camera_metadata"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_9d
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualCameraMetadata:Z

    if-lt v2, v3, :cond_a9

    .line 44
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v5, :cond_a9

    move v6, v0

    goto :goto_af

    :cond_a9
    const-string v6, "virtual_camera_on_open"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_af
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualCameraOnOpen:Z

    .line 45
    const-string v6, "virtual_camera_support_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualCameraSupportApi:Z

    if-lt v2, v3, :cond_bd

    move v6, v0

    goto :goto_c3

    .line 46
    :cond_bd
    const-string v6, "virtual_display_insets"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_c3
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualDisplayInsets:Z

    if-lt v2, v3, :cond_c9

    move v6, v0

    goto :goto_cf

    .line 47
    :cond_c9
    const-string v6, "virtual_display_rotation_api"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_cf
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualDisplayRotationApi:Z

    if-lt v2, v3, :cond_d5

    move v6, v0

    goto :goto_db

    .line 48
    :cond_d5
    const-string v6, "virtual_rotary"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_db
    sput-boolean v6, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualRotary:Z

    if-lt v2, v3, :cond_e7

    .line 49
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v2

    if-lt v2, v5, :cond_e7

    move v1, v0

    goto :goto_ed

    :cond_e7
    const-string v2, "virtual_sensor_additional_info"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_ed
    sput-boolean v1, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualSensorAdditionalInfo:Z
    :try_end_ef
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_ef} :catch_82
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_ef} :catch_7f

    goto :goto_ff

    .line 56
    :goto_f0
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_ff

    .line 52
    :goto_f8
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    :goto_ff
    sput-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public activityControlApi()Z
    .registers 2

    .line 63
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 64
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 66
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->activityControlApi:Z

    return p0
.end method

.method public cameraMultipleInputStreams()Z
    .registers 2

    .line 71
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 72
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 74
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->cameraMultipleInputStreams:Z

    return p0
.end method

.method public defaultDeviceCameraAccessPolicy()Z
    .registers 2

    .line 79
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 80
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 82
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->defaultDeviceCameraAccessPolicy:Z

    return p0
.end method

.method public deviceAwareDisplayPower()Z
    .registers 2

    .line 87
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 88
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 90
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->deviceAwareDisplayPower:Z

    return p0
.end method

.method public deviceAwareTouchMode()Z
    .registers 2

    .line 95
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 96
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 98
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->deviceAwareTouchMode:Z

    return p0
.end method

.method public deviceAwareUiMode()Z
    .registers 2

    .line 103
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 104
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 106
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->deviceAwareUiMode:Z

    return p0
.end method

.method public enableLimitedVdmRole()Z
    .registers 2

    .line 111
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 112
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 114
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->enableLimitedVdmRole:Z

    return p0
.end method

.method public notificationsForDeviceStreaming()Z
    .registers 2

    .line 119
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 120
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 122
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->notificationsForDeviceStreaming:Z

    return p0
.end method

.method public statusBarAndInsets()Z
    .registers 2

    .line 127
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 128
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 130
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->statusBarAndInsets:Z

    return p0
.end method

.method public vdmMirrorDisplayPermission()Z
    .registers 2

    .line 135
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 136
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 138
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->vdmMirrorDisplayPermission:Z

    return p0
.end method

.method public viewconfigurationApis()Z
    .registers 2

    .line 143
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 144
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 146
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->viewconfigurationApis:Z

    return p0
.end method

.method public virtualCameraMetadata()Z
    .registers 2

    .line 151
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 152
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 154
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualCameraMetadata:Z

    return p0
.end method

.method public virtualCameraOnOpen()Z
    .registers 2

    .line 159
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 160
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 162
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualCameraOnOpen:Z

    return p0
.end method

.method public virtualCameraSupportApi()Z
    .registers 2

    .line 167
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 168
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 170
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualCameraSupportApi:Z

    return p0
.end method

.method public virtualDisplayInsets()Z
    .registers 2

    .line 175
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 176
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 178
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualDisplayInsets:Z

    return p0
.end method

.method public virtualDisplayRotationApi()Z
    .registers 2

    .line 183
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 184
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 186
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualDisplayRotationApi:Z

    return p0
.end method

.method public virtualRotary()Z
    .registers 2

    .line 191
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 192
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 194
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualRotary:Z

    return p0
.end method

.method public virtualSensorAdditionalInfo()Z
    .registers 2

    .line 199
    sget-boolean v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 200
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->init()V

    .line 202
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;->virtualSensorAdditionalInfo:Z

    return p0
.end method
