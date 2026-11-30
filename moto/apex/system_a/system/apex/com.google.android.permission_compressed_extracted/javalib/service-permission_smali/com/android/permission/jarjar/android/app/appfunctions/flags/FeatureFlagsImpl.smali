.class public final Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlags;


# static fields
.field private static enableAppFunctionManager:Z = false

.field private static enableAppFunctionPermissionV2:Z = false

.field private static enableAppInteractionApi:Z = false

.field private static enableDynamicAppFunctions:Z = false

.field private static volatile isCached:Z = false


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
    .registers 6

    .line 17
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.app.appfunctions.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 18
    const-string v2, "enable_app_function_permission_v2"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->enableAppFunctionPermissionV2:Z

    .line 19
    const-string v2, "enable_app_interaction_api"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->enableAppInteractionApi:Z

    .line 20
    const-string v2, "enable_dynamic_app_functions"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->enableDynamicAppFunctions:Z

    .line 21
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x24

    if-lt v2, v4, :cond_2a

    move v1, v0

    goto :goto_30

    :cond_2a
    const-string v2, "enable_app_function_manager"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_30
    sput-boolean v1, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->enableAppFunctionManager:Z
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_32} :catch_35
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_32} :catch_33

    goto :goto_46

    :catch_33
    move-exception v1

    goto :goto_37

    :catch_35
    move-exception v1

    goto :goto_3f

    .line 28
    :goto_37
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_46

    .line 24
    :goto_3f
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    :goto_46
    sput-boolean v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public enableAppFunctionManager()Z
    .registers 2

    .line 35
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 36
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 38
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->enableAppFunctionManager:Z

    return p0
.end method

.method public enableAppFunctionPermissionV2()Z
    .registers 2

    .line 43
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 44
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 46
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->enableAppFunctionPermissionV2:Z

    return p0
.end method

.method public enableAppInteractionApi()Z
    .registers 2

    .line 51
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 52
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 54
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->enableAppInteractionApi:Z

    return p0
.end method

.method public enableDynamicAppFunctions()Z
    .registers 2

    .line 59
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 60
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 62
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/appfunctions/flags/FeatureFlagsImpl;->enableDynamicAppFunctions:Z

    return p0
.end method
