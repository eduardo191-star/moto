.class public final Landroid/health/connect/DeviceDataSourceCapabilities;
.super Ljava/lang/Object;
.source "DeviceDataSourceCapabilities.java"


# instance fields
.field private final blacklist mRecordTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Landroid/health/connect/aidl/DeviceDataSourceCapabilities;)V
    .registers 5
    .param p1, "aidlCapabilities"    # Landroid/health/connect/aidl/DeviceDataSourceCapabilities;

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    iget-object v0, p1, Landroid/health/connect/aidl/DeviceDataSourceCapabilities;->recordTypeIds:[I

    if-nez v0, :cond_11

    .line 45
    invoke-static {}, Ljava/util/Set;->of()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/DeviceDataSourceCapabilities;->mRecordTypes:Ljava/util/Set;

    goto :goto_39

    .line 47
    :cond_11
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v0

    .line 48
    .local v0, "mappings":Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;
    iget-object v1, p1, Landroid/health/connect/aidl/DeviceDataSourceCapabilities;->recordTypeIds:[I

    .line 49
    invoke-static {v1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v1

    new-instance v2, Landroid/health/connect/DeviceDataSourceCapabilities$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Landroid/health/connect/DeviceDataSourceCapabilities$$ExternalSyntheticLambda0;-><init>(Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;)V

    .line 50
    invoke-interface {v1, v2}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/health/connect/DeviceDataSourceCapabilities$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Landroid/health/connect/DeviceDataSourceCapabilities$$ExternalSyntheticLambda1;-><init>()V

    .line 51
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 52
    invoke-static {}, Ljava/util/stream/Collectors;->toUnmodifiableSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    iput-object v1, p0, Landroid/health/connect/DeviceDataSourceCapabilities;->mRecordTypes:Ljava/util/Set;

    .line 54
    .end local v0    # "mappings":Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;
    :goto_39
    return-void
.end method

.method static synthetic blacklist lambda$new$0(Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;I)Ljava/lang/Class;
    .registers 4
    .param p0, "mappings"    # Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;
    .param p1, "id"    # I

    .line 50
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    return-object v0
.end method


# virtual methods
.method public blacklist getRecordTypes()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Landroid/health/connect/DeviceDataSourceCapabilities;->mRecordTypes:Ljava/util/Set;

    return-object v0
.end method
