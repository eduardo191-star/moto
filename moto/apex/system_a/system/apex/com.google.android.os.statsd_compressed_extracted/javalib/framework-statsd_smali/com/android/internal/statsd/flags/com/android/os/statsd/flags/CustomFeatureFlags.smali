.class public Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mReadOnlyFlagsSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/function/BiPredicate;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 15
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    new-instance v0, Ljava/util/HashSet;

    const-string v9, "com.android.internal.statsd.flags.com.android.os.statsd.flags.use_iouring_socket_listener"

    const-string v10, ""

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.add_config_fd"

    const-string v2, "com.android.internal.statsd.flags.com.android.os.statsd.flags.enable_logging_rate_stats_collection"

    const-string v3, "com.android.internal.statsd.flags.com.android.os.statsd.flags.keep_value_metric_max_dimension_bucket"

    const-string v4, "com.android.internal.statsd.flags.com.android.os.statsd.flags.logging_control_enabled"

    const-string v5, "com.android.internal.statsd.flags.com.android.os.statsd.flags.logging_rate_limit_enabled"

    const-string v6, "com.android.internal.statsd.flags.com.android.os.statsd.flags.parallel_pulls"

    const-string v7, "com.android.internal.statsd.flags.com.android.os.statsd.flags.partial_invalid_configs"

    const-string v8, "com.android.internal.statsd.flags.com.android.os.statsd.flags.trigger_uprobestats"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v1

    .line 113
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 16
    iput-object p1, p0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 17
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2

    .line 91
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public blacklist addConfigFd()Z
    .registers 3

    .line 21
    new-instance v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.add_config_fd"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableLoggingRateStatsCollection()Z
    .registers 3

    .line 28
    new-instance v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.enable_logging_rate_stats_collection"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 99
    const-string v7, "com.android.internal.statsd.flags.com.android.os.statsd.flags.trigger_uprobestats"

    const-string v8, "com.android.internal.statsd.flags.com.android.os.statsd.flags.use_iouring_socket_listener"

    const-string v0, "com.android.internal.statsd.flags.com.android.os.statsd.flags.add_config_fd"

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.enable_logging_rate_stats_collection"

    const-string v2, "com.android.internal.statsd.flags.com.android.os.statsd.flags.keep_value_metric_max_dimension_bucket"

    const-string v3, "com.android.internal.statsd.flags.com.android.os.statsd.flags.logging_control_enabled"

    const-string v4, "com.android.internal.statsd.flags.com.android.os.statsd.flags.logging_rate_limit_enabled"

    const-string v5, "com.android.internal.statsd.flags.com.android.os.statsd.flags.parallel_pulls"

    const-string v6, "com.android.internal.statsd.flags.com.android.os.statsd.flags.partial_invalid_configs"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z
    .registers 4
    .param p1, "flagName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 95
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/FeatureFlags;>;"
    iget-object v0, p0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 82
    iget-object v0, p0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 83
    invoke-direct {p0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->isOptimizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 84
    const/4 v0, 0x1

    return v0

    .line 86
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist keepValueMetricMaxDimensionBucket()Z
    .registers 3

    .line 35
    new-instance v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.keep_value_metric_max_dimension_bucket"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist loggingControlEnabled()Z
    .registers 3

    .line 42
    new-instance v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.logging_control_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist loggingRateLimitEnabled()Z
    .registers 3

    .line 49
    new-instance v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.logging_rate_limit_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist parallelPulls()Z
    .registers 3

    .line 56
    new-instance v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.parallel_pulls"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist partialInvalidConfigs()Z
    .registers 3

    .line 63
    new-instance v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.partial_invalid_configs"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist triggerUprobestats()Z
    .registers 3

    .line 70
    new-instance v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.trigger_uprobestats"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist useIouringSocketListener()Z
    .registers 3

    .line 77
    new-instance v0, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "com.android.internal.statsd.flags.com.android.os.statsd.flags.use_iouring_socket_listener"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/statsd/flags/com/android/os/statsd/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
