.class public final Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;


# static fields
.field private static arrSetframerateApi:Z = false

.field private static arrSurfacecontrolSetframerateApi:Z = false

.field private static disableSyntheticVsyncForPerformance:Z = false

.field private static volatile isCached:Z = false

.field private static parseEdidVersionAndInputTypeV2:Z = false

.field private static readbackScreenshot:Z = false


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

    .line 18
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "com.android.graphics.surfaceflinger.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 19
    const-string v2, "arr_setframerate_api"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->arrSetframerateApi:Z

    .line 20
    const-string v2, "arr_surfacecontrol_setframerate_api"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->arrSurfacecontrolSetframerateApi:Z

    .line 21
    const-string v2, "disable_synthetic_vsync_for_performance"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->disableSyntheticVsyncForPerformance:Z

    .line 22
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x24

    if-lt v2, v4, :cond_37

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v2

    const v4, 0x36ee81

    if-lt v2, v4, :cond_37

    move v2, v0

    goto :goto_3d

    :catch_33
    move-exception v1

    goto :goto_48

    :catch_35
    move-exception v1

    goto :goto_50

    :cond_37
    const-string v2, "readback_screenshot"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    :goto_3d
    sput-boolean v2, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->readbackScreenshot:Z

    .line 23
    const-string v2, "parse_edid_version_and_input_type_v2"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->parseEdidVersionAndInputTypeV2:Z
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_47} :catch_35
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_47} :catch_33

    goto :goto_57

    .line 30
    :goto_48
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_57

    .line 26
    :goto_50
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    :goto_57
    sput-boolean v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public arrSetframerateApi()Z
    .registers 2

    .line 37
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 38
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->init()V

    .line 40
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->arrSetframerateApi:Z

    return p0
.end method

.method public arrSurfacecontrolSetframerateApi()Z
    .registers 2

    .line 45
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 46
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->init()V

    .line 48
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->arrSurfacecontrolSetframerateApi:Z

    return p0
.end method

.method public disableSyntheticVsyncForPerformance()Z
    .registers 2

    .line 53
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 54
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->init()V

    .line 56
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->disableSyntheticVsyncForPerformance:Z

    return p0
.end method

.method public parseEdidVersionAndInputTypeV2()Z
    .registers 2

    .line 61
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 62
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->init()V

    .line 64
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->parseEdidVersionAndInputTypeV2:Z

    return p0
.end method

.method public readbackScreenshot()Z
    .registers 2

    .line 69
    sget-boolean v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 70
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->init()V

    .line 72
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;->readbackScreenshot:Z

    return p0
.end method
