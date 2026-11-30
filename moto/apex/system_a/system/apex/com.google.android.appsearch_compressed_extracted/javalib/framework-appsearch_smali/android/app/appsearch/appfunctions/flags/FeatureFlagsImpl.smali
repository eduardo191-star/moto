.class public final Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Landroid/app/appsearch/appfunctions/flags/FeatureFlags;


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "FeatureFlagsImplExport"

.field private static blacklist enableAppFunctionManager:Z = false

.field private static blacklist enableAppFunctionPermissionV2:Z = false

.field private static blacklist enableAppInteractionApi:Z = false

.field private static blacklist enableDynamicAppFunctions:Z = false

.field private static volatile blacklist isCached:Z = false


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private blacklist init()V
    .registers 6

    .line 1
    const-string p0, "FeatureFlagsImplExport"

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    :try_start_3
    const-string v1, "android.app.appfunctions.flags"

    .line 5
    .line 6
    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const-string v2, "enable_app_function_permission_v2"

    .line 11
    .line 12
    const/4 v3, 0x0

    .line 13
    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    sput-boolean v2, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableAppFunctionPermissionV2:Z

    .line 18
    .line 19
    const-string v2, "enable_app_interaction_api"

    .line 20
    .line 21
    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    sput-boolean v2, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableAppInteractionApi:Z

    .line 26
    .line 27
    const-string v2, "enable_dynamic_app_functions"

    .line 28
    .line 29
    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    sput-boolean v2, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableDynamicAppFunctions:Z

    .line 34
    .line 35
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 36
    .line 37
    const/16 v4, 0x24

    .line 38
    .line 39
    if-lt v2, v4, :cond_2a

    .line 40
    .line 41
    move v1, v0

    .line 42
    goto :goto_30

    .line 43
    :cond_2a
    const-string v2, "enable_app_function_manager"

    .line 44
    .line 45
    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    :goto_30
    sput-boolean v1, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableAppFunctionManager:Z
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_32} :catch_35
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_32} :catch_33

    .line 50
    .line 51
    goto :goto_46

    .line 52
    :catch_33
    move-exception v1

    .line 53
    goto :goto_37

    .line 54
    :catch_35
    move-exception v1

    .line 55
    goto :goto_3f

    .line 56
    :goto_37
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    goto :goto_46

    .line 64
    :goto_3f
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    :goto_46
    sput-boolean v0, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    .line 72
    .line 73
    return-void
.end method


# virtual methods
.method public blacklist enableAppFunctionManager()Z
    .registers 2

    .line 1
    sget-boolean v0, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    invoke-direct {p0}, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 6
    .line 7
    .line 8
    :cond_7
    sget-boolean p0, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableAppFunctionManager:Z

    .line 9
    .line 10
    return p0
.end method

.method public blacklist enableAppFunctionPermissionV2()Z
    .registers 2

    .line 1
    sget-boolean v0, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    invoke-direct {p0}, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 6
    .line 7
    .line 8
    :cond_7
    sget-boolean p0, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableAppFunctionPermissionV2:Z

    .line 9
    .line 10
    return p0
.end method

.method public blacklist enableAppInteractionApi()Z
    .registers 2

    .line 1
    sget-boolean v0, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    invoke-direct {p0}, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 6
    .line 7
    .line 8
    :cond_7
    sget-boolean p0, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableAppInteractionApi:Z

    .line 9
    .line 10
    return p0
.end method

.method public blacklist enableDynamicAppFunctions()Z
    .registers 2

    .line 1
    sget-boolean v0, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    invoke-direct {p0}, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 6
    .line 7
    .line 8
    :cond_7
    sget-boolean p0, Landroid/app/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableDynamicAppFunctions:Z

    .line 9
    .line 10
    return p0
.end method
