.class public final Landroid/os/profiling/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/os/profiling/FeatureFlags;


# static fields
.field private static blacklist redactionEnabled:Z

.field private static blacklist system_performance_is_cached:Z

.field private static blacklist telemetryApis:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 8
    const/4 v0, 0x0

    sput-boolean v0, Landroid/os/profiling/FeatureFlagsImpl;->system_performance_is_cached:Z

    .line 9
    sput-boolean v0, Landroid/os/profiling/FeatureFlagsImpl;->redactionEnabled:Z

    .line 10
    sput-boolean v0, Landroid/os/profiling/FeatureFlagsImpl;->telemetryApis:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist load_overrides_system_performance()V
    .registers 4

    .line 14
    :try_start_0
    const-string v0, "system_performance"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    .line 15
    .local v0, "properties":Landroid/provider/DeviceConfig$Properties;
    const-string v2, "android.os.profiling.redaction_enabled"

    .line 16
    invoke-virtual {v0, v2, v1}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Landroid/os/profiling/FeatureFlagsImpl;->redactionEnabled:Z

    .line 17
    const-string v2, "android.os.profiling.telemetry_apis"

    .line 18
    invoke-virtual {v0, v2, v1}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Landroid/os/profiling/FeatureFlagsImpl;->telemetryApis:Z
    :try_end_19
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_19} :catch_1e

    .line 28
    .end local v0    # "properties":Landroid/provider/DeviceConfig$Properties;
    nop

    .line 29
    const/4 v0, 0x1

    sput-boolean v0, Landroid/os/profiling/FeatureFlagsImpl;->system_performance_is_cached:Z

    .line 30
    return-void

    .line 19
    :catch_1e
    move-exception v0

    .line 20
    .local v0, "e":Ljava/lang/NullPointerException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Cannot read value from namespace system_performance from DeviceConfig. It could be that the code using flag executed before SettingsProvider initialization. Please use fixed read-only flag by adding is_fixed_read_only: true in flag declaration."

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public blacklist redactionEnabled()Z
    .registers 2

    .line 34
    sget-boolean v0, Landroid/os/profiling/FeatureFlagsImpl;->system_performance_is_cached:Z

    if-nez v0, :cond_7

    .line 35
    invoke-direct {p0}, Landroid/os/profiling/FeatureFlagsImpl;->load_overrides_system_performance()V

    .line 37
    :cond_7
    sget-boolean v0, Landroid/os/profiling/FeatureFlagsImpl;->redactionEnabled:Z

    return v0
.end method

.method public blacklist telemetryApis()Z
    .registers 2

    .line 42
    sget-boolean v0, Landroid/os/profiling/FeatureFlagsImpl;->system_performance_is_cached:Z

    if-nez v0, :cond_7

    .line 43
    invoke-direct {p0}, Landroid/os/profiling/FeatureFlagsImpl;->load_overrides_system_performance()V

    .line 45
    :cond_7
    sget-boolean v0, Landroid/os/profiling/FeatureFlagsImpl;->telemetryApis:Z

    return v0
.end method
