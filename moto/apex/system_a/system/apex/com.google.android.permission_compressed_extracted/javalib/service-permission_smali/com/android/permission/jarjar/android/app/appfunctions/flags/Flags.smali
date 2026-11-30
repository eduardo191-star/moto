.class public final Lcom/android/permission/jarjar/android/app/appfunctions/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags; = null

.field public static final FLAG_ENABLE_APP_FUNCTION_MANAGER:Ljava/lang/String; = "android.app.appfunctions.flags.enable_app_function_manager"

.field public static final FLAG_ENABLE_APP_FUNCTION_PERMISSION_V2:Ljava/lang/String; = "android.app.appfunctions.flags.enable_app_function_permission_v2"

.field public static final FLAG_ENABLE_APP_INTERACTION_API:Ljava/lang/String; = "android.app.appfunctions.flags.enable_app_interaction_api"

.field public static final FLAG_ENABLE_DYNAMIC_APP_FUNCTIONS:Ljava/lang/String; = "android.app.appfunctions.flags.enable_dynamic_app_functions"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    new-instance v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enableAppFunctionManager()Z
    .registers 2

    .line 17
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 20
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags;->enableAppFunctionManager()Z

    move-result v0

    return v0
.end method

.method public static enableAppFunctionPermissionV2()Z
    .registers 1

    .line 24
    sget-object v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags;->enableAppFunctionPermissionV2()Z

    move-result v0

    return v0
.end method

.method public static enableAppInteractionApi()Z
    .registers 1

    .line 28
    sget-object v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags;->enableAppInteractionApi()Z

    move-result v0

    return v0
.end method

.method public static enableDynamicAppFunctions()Z
    .registers 1

    .line 32
    sget-object v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags;->enableDynamicAppFunctions()Z

    move-result v0

    return v0
.end method
