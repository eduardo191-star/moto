.class Landroid/health/connect/HealthConnectManager$LazyHolder;
.super Ljava/lang/Object;
.source "HealthConnectManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/HealthConnectManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LazyHolder"
.end annotation


# static fields
.field private static final blacklist PERMISSION_SENSITIVE_DEVICE_DATA_SOURCE_CAPABILITIES_INSTANCE:Ljava/util/Set;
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
.method static bridge synthetic blacklist -$$Nest$sfgetPERMISSION_SENSITIVE_DEVICE_DATA_SOURCE_CAPABILITIES_INSTANCE()Ljava/util/Set;
    .registers 1

    sget-object v0, Landroid/health/connect/HealthConnectManager$LazyHolder;->PERMISSION_SENSITIVE_DEVICE_DATA_SOURCE_CAPABILITIES_INSTANCE:Ljava/util/Set;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 253
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptors;->getAllDataTypeDescriptors()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/HealthConnectManager$LazyHolder$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/HealthConnectManager$LazyHolder$$ExternalSyntheticLambda0;-><init>()V

    .line 254
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/HealthConnectManager$LazyHolder$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Landroid/health/connect/HealthConnectManager$LazyHolder$$ExternalSyntheticLambda1;-><init>()V

    .line 255
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 259
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    sput-object v0, Landroid/health/connect/HealthConnectManager$LazyHolder;->PERMISSION_SENSITIVE_DEVICE_DATA_SOURCE_CAPABILITIES_INSTANCE:Ljava/util/Set;

    .line 252
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$static$0(Ljava/lang/Class;)Z
    .registers 2
    .param p0, "recordType"    # Ljava/lang/Class;

    .line 257
    invoke-static {}, Landroid/health/connect/HealthConnectManager;->-$$Nest$sfgetNON_PERMISSION_SENSITIVE_DEVICE_DATA_SOURCE_CAPABILITIES()Ljava/util/Set;

    move-result-object v0

    .line 258
    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 257
    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
