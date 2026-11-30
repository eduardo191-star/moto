.class public final Landroid/app/appsearch/appfunctions/flags/Flags;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# static fields
.field private static blacklist FEATURE_FLAGS:Landroid/app/appsearch/appfunctions/flags/FeatureFlags; = null

.field public static final blacklist FLAG_ENABLE_APP_FUNCTION_MANAGER:Ljava/lang/String; = "android.app.appfunctions.flags.enable_app_function_manager"

.field public static final blacklist FLAG_ENABLE_APP_FUNCTION_PERMISSION_V2:Ljava/lang/String; = "android.app.appfunctions.flags.enable_app_function_permission_v2"

.field public static final blacklist FLAG_ENABLE_APP_INTERACTION_API:Ljava/lang/String; = "android.app.appfunctions.flags.enable_app_interaction_api"

.field public static final blacklist FLAG_ENABLE_DYNAMIC_APP_FUNCTIONS:Ljava/lang/String; = "android.app.appfunctions.flags.enable_dynamic_app_functions"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/app/appsearch/appfunctions/flags/Flags;->FEATURE_FLAGS:Landroid/app/appsearch/appfunctions/flags/FeatureFlags;

    .line 7
    .line 8
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static blacklist enableAppFunctionManager()Z
    .registers 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x24

    .line 4
    .line 5
    if-lt v0, v1, :cond_8

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    return v0

    .line 9
    :cond_8
    sget-object v0, Landroid/app/appsearch/appfunctions/flags/Flags;->FEATURE_FLAGS:Landroid/app/appsearch/appfunctions/flags/FeatureFlags;

    .line 10
    .line 11
    invoke-interface {v0}, Landroid/app/appsearch/appfunctions/flags/FeatureFlags;->enableAppFunctionManager()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    return v0
.end method

.method public static blacklist enableAppFunctionPermissionV2()Z
    .registers 1

    .line 1
    sget-object v0, Landroid/app/appsearch/appfunctions/flags/Flags;->FEATURE_FLAGS:Landroid/app/appsearch/appfunctions/flags/FeatureFlags;

    .line 2
    .line 3
    invoke-interface {v0}, Landroid/app/appsearch/appfunctions/flags/FeatureFlags;->enableAppFunctionPermissionV2()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public static blacklist enableAppInteractionApi()Z
    .registers 1

    .line 1
    sget-object v0, Landroid/app/appsearch/appfunctions/flags/Flags;->FEATURE_FLAGS:Landroid/app/appsearch/appfunctions/flags/FeatureFlags;

    .line 2
    .line 3
    invoke-interface {v0}, Landroid/app/appsearch/appfunctions/flags/FeatureFlags;->enableAppInteractionApi()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public static blacklist enableDynamicAppFunctions()Z
    .registers 1

    .line 1
    sget-object v0, Landroid/app/appsearch/appfunctions/flags/Flags;->FEATURE_FLAGS:Landroid/app/appsearch/appfunctions/flags/FeatureFlags;

    .line 2
    .line 3
    invoke-interface {v0}, Landroid/app/appsearch/appfunctions/flags/FeatureFlags;->enableDynamicAppFunctions()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method
