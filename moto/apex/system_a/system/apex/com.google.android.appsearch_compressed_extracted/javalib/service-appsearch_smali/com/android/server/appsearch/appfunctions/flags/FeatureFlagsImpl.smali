.class public abstract Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static enableAppFunctionPermissionV2:Z = false

.field public static enableDynamicAppFunctions:Z = false

.field public static volatile isCached:Z = false


# direct methods
.method public static init()V
    .registers 5

    .line 1
    const-string v0, "FeatureFlagsImplExport"

    .line 2
    .line 3
    :try_start_2
    const-string v1, "android.app.appfunctions.flags"

    .line 4
    .line 5
    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const-string v2, "enable_app_function_permission_v2"

    .line 10
    .line 11
    const/4 v3, 0x0

    .line 12
    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    sput-boolean v2, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableAppFunctionPermissionV2:Z

    .line 17
    .line 18
    const-string v2, "enable_app_interaction_api"

    .line 19
    .line 20
    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 21
    .line 22
    .line 23
    const-string v2, "enable_dynamic_app_functions"

    .line 24
    .line 25
    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    sput-boolean v2, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableDynamicAppFunctions:Z

    .line 30
    .line 31
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 32
    .line 33
    const/16 v4, 0x24

    .line 34
    .line 35
    if-lt v2, v4, :cond_25

    .line 36
    .line 37
    goto :goto_3e

    .line 38
    :cond_25
    const-string v2, "enable_app_function_manager"

    .line 39
    .line 40
    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2a} :catch_2d
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2a} :catch_2b

    .line 41
    .line 42
    .line 43
    goto :goto_3e

    .line 44
    :catch_2b
    move-exception v1

    .line 45
    goto :goto_2f

    .line 46
    :catch_2d
    move-exception v1

    .line 47
    goto :goto_37

    .line 48
    :goto_2f
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    .line 54
    .line 55
    goto :goto_3e

    .line 56
    :goto_37
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    :goto_3e
    const/4 v0, 0x1

    .line 64
    sput-boolean v0, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    .line 65
    .line 66
    return-void
.end method
