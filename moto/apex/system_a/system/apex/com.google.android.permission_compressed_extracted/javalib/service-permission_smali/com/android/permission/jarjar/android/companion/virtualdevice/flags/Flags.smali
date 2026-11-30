.class public final Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags; = null

.field public static final FLAG_ACTIVITY_CONTROL_API:Ljava/lang/String; = "android.companion.virtualdevice.flags.activity_control_api"

.field public static final FLAG_CAMERA_MULTIPLE_INPUT_STREAMS:Ljava/lang/String; = "android.companion.virtualdevice.flags.camera_multiple_input_streams"

.field public static final FLAG_DEFAULT_DEVICE_CAMERA_ACCESS_POLICY:Ljava/lang/String; = "android.companion.virtualdevice.flags.default_device_camera_access_policy"

.field public static final FLAG_DEVICE_AWARE_DISPLAY_POWER:Ljava/lang/String; = "android.companion.virtualdevice.flags.device_aware_display_power"

.field public static final FLAG_DEVICE_AWARE_TOUCH_MODE:Ljava/lang/String; = "android.companion.virtualdevice.flags.device_aware_touch_mode"

.field public static final FLAG_DEVICE_AWARE_UI_MODE:Ljava/lang/String; = "android.companion.virtualdevice.flags.device_aware_ui_mode"

.field public static final FLAG_ENABLE_LIMITED_VDM_ROLE:Ljava/lang/String; = "android.companion.virtualdevice.flags.enable_limited_vdm_role"

.field public static final FLAG_NOTIFICATIONS_FOR_DEVICE_STREAMING:Ljava/lang/String; = "android.companion.virtualdevice.flags.notifications_for_device_streaming"

.field public static final FLAG_STATUS_BAR_AND_INSETS:Ljava/lang/String; = "android.companion.virtualdevice.flags.status_bar_and_insets"

.field public static final FLAG_VDM_MIRROR_DISPLAY_PERMISSION:Ljava/lang/String; = "android.companion.virtualdevice.flags.vdm_mirror_display_permission"

.field public static final FLAG_VIEWCONFIGURATION_APIS:Ljava/lang/String; = "android.companion.virtualdevice.flags.viewconfiguration_apis"

.field public static final FLAG_VIRTUAL_CAMERA_METADATA:Ljava/lang/String; = "android.companion.virtualdevice.flags.virtual_camera_metadata"

.field public static final FLAG_VIRTUAL_CAMERA_ON_OPEN:Ljava/lang/String; = "android.companion.virtualdevice.flags.virtual_camera_on_open"

.field public static final FLAG_VIRTUAL_CAMERA_SUPPORT_API:Ljava/lang/String; = "android.companion.virtualdevice.flags.virtual_camera_support_api"

.field public static final FLAG_VIRTUAL_DISPLAY_INSETS:Ljava/lang/String; = "android.companion.virtualdevice.flags.virtual_display_insets"

.field public static final FLAG_VIRTUAL_DISPLAY_ROTATION_API:Ljava/lang/String; = "android.companion.virtualdevice.flags.virtual_display_rotation_api"

.field public static final FLAG_VIRTUAL_ROTARY:Ljava/lang/String; = "android.companion.virtualdevice.flags.virtual_rotary"

.field public static final FLAG_VIRTUAL_SENSOR_ADDITIONAL_INFO:Ljava/lang/String; = "android.companion.virtualdevice.flags.virtual_sensor_additional_info"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 152
    new-instance v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static activityControlApi()Z
    .registers 2

    .line 45
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 48
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->activityControlApi()Z

    move-result v0

    return v0
.end method

.method public static cameraMultipleInputStreams()Z
    .registers 1

    .line 52
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->cameraMultipleInputStreams()Z

    move-result v0

    return v0
.end method

.method public static defaultDeviceCameraAccessPolicy()Z
    .registers 2

    .line 56
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 59
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->defaultDeviceCameraAccessPolicy()Z

    move-result v0

    return v0
.end method

.method public static deviceAwareDisplayPower()Z
    .registers 2

    .line 63
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 66
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->deviceAwareDisplayPower()Z

    move-result v0

    return v0
.end method

.method public static deviceAwareTouchMode()Z
    .registers 1

    .line 70
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->deviceAwareTouchMode()Z

    move-result v0

    return v0
.end method

.method public static deviceAwareUiMode()Z
    .registers 1

    .line 74
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->deviceAwareUiMode()Z

    move-result v0

    return v0
.end method

.method public static enableLimitedVdmRole()Z
    .registers 1

    .line 78
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->enableLimitedVdmRole()Z

    move-result v0

    return v0
.end method

.method public static notificationsForDeviceStreaming()Z
    .registers 2

    .line 82
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 85
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->notificationsForDeviceStreaming()Z

    move-result v0

    return v0
.end method

.method public static statusBarAndInsets()Z
    .registers 2

    .line 89
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 92
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->statusBarAndInsets()Z

    move-result v0

    return v0
.end method

.method public static vdmMirrorDisplayPermission()Z
    .registers 1

    .line 96
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->vdmMirrorDisplayPermission()Z

    move-result v0

    return v0
.end method

.method public static viewconfigurationApis()Z
    .registers 2

    .line 100
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 103
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->viewconfigurationApis()Z

    move-result v0

    return v0
.end method

.method public static virtualCameraMetadata()Z
    .registers 2

    .line 107
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 110
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->virtualCameraMetadata()Z

    move-result v0

    return v0
.end method

.method public static virtualCameraOnOpen()Z
    .registers 2

    .line 114
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 117
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->virtualCameraOnOpen()Z

    move-result v0

    return v0
.end method

.method public static virtualCameraSupportApi()Z
    .registers 1

    .line 121
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->virtualCameraSupportApi()Z

    move-result v0

    return v0
.end method

.method public static virtualDisplayInsets()Z
    .registers 2

    .line 125
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 128
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->virtualDisplayInsets()Z

    move-result v0

    return v0
.end method

.method public static virtualDisplayRotationApi()Z
    .registers 2

    .line 132
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 135
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->virtualDisplayRotationApi()Z

    move-result v0

    return v0
.end method

.method public static virtualRotary()Z
    .registers 2

    .line 139
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 142
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->virtualRotary()Z

    move-result v0

    return v0
.end method

.method public static virtualSensorAdditionalInfo()Z
    .registers 2

    .line 146
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 149
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/companion/virtualdevice/flags/FeatureFlags;->virtualSensorAdditionalInfo()Z

    move-result v0

    return v0
.end method
