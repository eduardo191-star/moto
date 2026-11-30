.class public final Lcom/android/permission/jarjar/com/android/input/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags; = null

.field public static final FLAG_ENABLE_ATTENTION_SERVICE_APIS:Ljava/lang/String; = "com.android.input.flags.enable_attention_service_apis"

.field public static final FLAG_INPUT_DEVICE_PRIMARY_DIRECTIONAL_MOTION_AXIS_API:Ljava/lang/String; = "com.android.input.flags.input_device_primary_directional_motion_axis_api"

.field public static final FLAG_INPUT_DEVICE_VIEW_BEHAVIOR_API:Ljava/lang/String; = "com.android.input.flags.input_device_view_behavior_api"

.field public static final FLAG_OVERRIDE_KEY_BEHAVIOR_PERMISSION_APIS:Ljava/lang/String; = "com.android.input.flags.override_key_behavior_permission_apis"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    new-instance v0, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/com/android/input/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enableAttentionServiceApis()Z
    .registers 1

    .line 17
    sget-object v0, Lcom/android/permission/jarjar/com/android/input/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags;->enableAttentionServiceApis()Z

    move-result v0

    return v0
.end method

.method public static inputDevicePrimaryDirectionalMotionAxisApi()Z
    .registers 1

    .line 21
    sget-object v0, Lcom/android/permission/jarjar/com/android/input/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags;->inputDevicePrimaryDirectionalMotionAxisApi()Z

    move-result v0

    return v0
.end method

.method public static inputDeviceViewBehaviorApi()Z
    .registers 2

    .line 25
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 28
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/input/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags;->inputDeviceViewBehaviorApi()Z

    move-result v0

    return v0
.end method

.method public static overrideKeyBehaviorPermissionApis()Z
    .registers 2

    .line 32
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 35
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/com/android/input/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags;->overrideKeyBehaviorPermissionApis()Z

    move-result v0

    return v0
.end method
