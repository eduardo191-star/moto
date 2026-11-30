.class public final Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags; = null

.field public static final FLAG_ARR_SETFRAMERATE_API:Ljava/lang/String; = "com.android.graphics.surfaceflinger.flags.arr_setframerate_api"

.field public static final FLAG_ARR_SURFACECONTROL_SETFRAMERATE_API:Ljava/lang/String; = "com.android.graphics.surfaceflinger.flags.arr_surfacecontrol_setframerate_api"

.field public static final FLAG_DISABLE_SYNTHETIC_VSYNC_FOR_PERFORMANCE:Ljava/lang/String; = "com.android.graphics.surfaceflinger.flags.disable_synthetic_vsync_for_performance"

.field public static final FLAG_PARSE_EDID_VERSION_AND_INPUT_TYPE_V2:Ljava/lang/String; = "com.android.graphics.surfaceflinger.flags.parse_edid_version_and_input_type_v2"

.field public static final FLAG_READBACK_SCREENSHOT:Ljava/lang/String; = "com.android.graphics.surfaceflinger.flags.readback_screenshot"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 41
    new-instance v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static arrSetframerateApi()Z
    .registers 1

    .line 19
    sget-object v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;->arrSetframerateApi()Z

    move-result v0

    return v0
.end method

.method public static arrSurfacecontrolSetframerateApi()Z
    .registers 1

    .line 23
    sget-object v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;->arrSurfacecontrolSetframerateApi()Z

    move-result v0

    return v0
.end method

.method public static disableSyntheticVsyncForPerformance()Z
    .registers 1

    .line 27
    sget-object v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;->disableSyntheticVsyncForPerformance()Z

    move-result v0

    return v0
.end method

.method public static parseEdidVersionAndInputTypeV2()Z
    .registers 1

    .line 31
    sget-object v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;->parseEdidVersionAndInputTypeV2()Z

    move-result v0

    return v0
.end method

.method public static readbackScreenshot()Z
    .registers 2

    .line 35
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 38
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/android/graphics/surfaceflinger/flags/FeatureFlags;->readbackScreenshot()Z

    move-result v0

    return v0
.end method
