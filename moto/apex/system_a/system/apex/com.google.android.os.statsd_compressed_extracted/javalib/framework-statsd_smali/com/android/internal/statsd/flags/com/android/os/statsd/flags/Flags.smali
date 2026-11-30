.class public final Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags; = null

.field public static final blacklist FLAG_ADD_CONFIG_FD:Ljava/lang/String; = "com.android.internal.statsd.flags.com.android.os.statsd.flags.add_config_fd"

.field public static final blacklist FLAG_ENABLE_LOGGING_RATE_STATS_COLLECTION:Ljava/lang/String; = "com.android.internal.statsd.flags.com.android.os.statsd.flags.enable_logging_rate_stats_collection"

.field public static final blacklist FLAG_KEEP_VALUE_METRIC_MAX_DIMENSION_BUCKET:Ljava/lang/String; = "com.android.internal.statsd.flags.com.android.os.statsd.flags.keep_value_metric_max_dimension_bucket"

.field public static final blacklist FLAG_LOGGING_CONTROL_ENABLED:Ljava/lang/String; = "com.android.internal.statsd.flags.com.android.os.statsd.flags.logging_control_enabled"

.field public static final blacklist FLAG_LOGGING_RATE_LIMIT_ENABLED:Ljava/lang/String; = "com.android.internal.statsd.flags.com.android.os.statsd.flags.logging_rate_limit_enabled"

.field public static final blacklist FLAG_PARALLEL_PULLS:Ljava/lang/String; = "com.android.internal.statsd.flags.com.android.os.statsd.flags.parallel_pulls"

.field public static final blacklist FLAG_PARTIAL_INVALID_CONFIGS:Ljava/lang/String; = "com.android.internal.statsd.flags.com.android.os.statsd.flags.partial_invalid_configs"

.field public static final blacklist FLAG_TRIGGER_UPROBESTATS:Ljava/lang/String; = "com.android.internal.statsd.flags.com.android.os.statsd.flags.trigger_uprobestats"

.field public static final blacklist FLAG_USE_IOURING_SOCKET_LISTENER:Ljava/lang/String; = "com.android.internal.statsd.flags.com.android.os.statsd.flags.use_iouring_socket_listener"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 70
    new-instance v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;->FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist addConfigFd()Z
    .registers 1

    .line 27
    sget-object v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;->FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;->addConfigFd()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableLoggingRateStatsCollection()Z
    .registers 1

    .line 32
    sget-object v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;->FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;->enableLoggingRateStatsCollection()Z

    move-result v0

    return v0
.end method

.method public static blacklist keepValueMetricMaxDimensionBucket()Z
    .registers 1

    .line 37
    sget-object v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;->FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;->keepValueMetricMaxDimensionBucket()Z

    move-result v0

    return v0
.end method

.method public static blacklist loggingControlEnabled()Z
    .registers 1

    .line 42
    sget-object v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;->FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;->loggingControlEnabled()Z

    move-result v0

    return v0
.end method

.method public static blacklist loggingRateLimitEnabled()Z
    .registers 1

    .line 47
    sget-object v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;->FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;->loggingRateLimitEnabled()Z

    move-result v0

    return v0
.end method

.method public static blacklist parallelPulls()Z
    .registers 1

    .line 52
    sget-object v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;->FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;->parallelPulls()Z

    move-result v0

    return v0
.end method

.method public static blacklist partialInvalidConfigs()Z
    .registers 1

    .line 57
    sget-object v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;->FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;->partialInvalidConfigs()Z

    move-result v0

    return v0
.end method

.method public static blacklist triggerUprobestats()Z
    .registers 1

    .line 62
    sget-object v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;->FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;->triggerUprobestats()Z

    move-result v0

    return v0
.end method

.method public static blacklist useIouringSocketListener()Z
    .registers 1

    .line 67
    sget-object v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/Flags;->FEATURE_FLAGS:Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;->useIouringSocketListener()Z

    move-result v0

    return v0
.end method
