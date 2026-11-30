.class public final Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlags;


# static fields
.field private static enableAttentionServiceApis:Z = false

.field private static inputDevicePrimaryDirectionalMotionAxisApi:Z = false

.field private static inputDeviceViewBehaviorApi:Z = false

.field private static volatile isCached:Z = false

.field private static overrideKeyBehaviorPermissionApis:Z = false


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
    .registers 7

    .line 17
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "com.android.input.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 18
    const-string v2, "enable_attention_service_apis"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->enableAttentionServiceApis:Z

    .line 19
    const-string v2, "input_device_primary_directional_motion_axis_api"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->inputDevicePrimaryDirectionalMotionAxisApi:Z

    .line 20
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x23

    if-lt v2, v4, :cond_22

    move v5, v0

    goto :goto_28

    :cond_22
    const-string v5, "input_device_view_behavior_api"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_28
    sput-boolean v5, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->inputDeviceViewBehaviorApi:Z

    if-lt v2, v4, :cond_2e

    move v1, v0

    goto :goto_34

    .line 21
    :cond_2e
    const-string v2, "override_key_behavior_permission_apis"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_34
    sput-boolean v1, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->overrideKeyBehaviorPermissionApis:Z
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_36} :catch_39
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_36} :catch_37

    goto :goto_4a

    :catch_37
    move-exception v1

    goto :goto_3b

    :catch_39
    move-exception v1

    goto :goto_43

    .line 28
    :goto_3b
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4a

    .line 24
    :goto_43
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    :goto_4a
    sput-boolean v0, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public enableAttentionServiceApis()Z
    .registers 2

    .line 35
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 36
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->init()V

    .line 38
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->enableAttentionServiceApis:Z

    return p0
.end method

.method public inputDevicePrimaryDirectionalMotionAxisApi()Z
    .registers 2

    .line 43
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 44
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->init()V

    .line 46
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->inputDevicePrimaryDirectionalMotionAxisApi:Z

    return p0
.end method

.method public inputDeviceViewBehaviorApi()Z
    .registers 2

    .line 51
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 52
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->init()V

    .line 54
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->inputDeviceViewBehaviorApi:Z

    return p0
.end method

.method public overrideKeyBehaviorPermissionApis()Z
    .registers 2

    .line 59
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 60
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->init()V

    .line 62
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/input/flags/FeatureFlagsImpl;->overrideKeyBehaviorPermissionApis:Z

    return p0
.end method
