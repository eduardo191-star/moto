.class public final Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;
.super Ljava/lang/Object;
.source "HealthConnectMappings.java"


# static fields
.field public static final blacklist WRITE:Ljava/lang/String; = ".WRITE_"

.field private static volatile blacklist sHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;


# instance fields
.field private final blacklist mDataCategoryToWritePermissionsMap:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mHealthDataCategories:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPermissionCategoryToReadPermissionMap:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPermissionCategoryToWritePermissionMap:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mReadPermissionToPermissionCategoryMap:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRecordClassToRecordIdMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRecordIdToDescriptorMap:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRecordIdToInternalRecordClassMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;>;>;"
        }
    .end annotation
.end field

.field private final blacklist mRecordIdToPermissionCategoriesMap:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mRecordIdToRecordClassMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mWritePermissionToDataCategoryMap:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$Nx_x1rh3BdagykdsURb0qk8DoYQ(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;)Ljava/util/stream/Stream;
    .registers 1

    invoke-static {p0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getWritePermissionStream(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public constructor blacklist <init>()V
    .registers 4

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptors;->getAllDataTypeDescriptors()Ljava/util/List;

    move-result-object v0

    .line 95
    .local v0, "dataTypeDescriptors":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;>;"
    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda15;

    invoke-direct {v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda15;-><init>()V

    .line 96
    invoke-static {v0, v1, v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->toArrayMap(Ljava/util/Collection;Ljava/util/function/Function;Ljava/util/function/Function;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordIdToDescriptorMap:Landroid/util/ArrayMap;

    .line 101
    nop

    .line 102
    invoke-static {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->createRecordIdToPermissionCategoriesMap(Ljava/util/List;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordIdToPermissionCategoriesMap:Landroid/util/ArrayMap;

    .line 103
    nop

    .line 104
    invoke-static {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->createPermissionCategoryToReadPermissionMap(Ljava/util/List;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mPermissionCategoryToReadPermissionMap:Landroid/util/ArrayMap;

    .line 105
    nop

    .line 106
    invoke-static {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->createPermissionCategoryToWritePermissionMap(Ljava/util/List;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mPermissionCategoryToWritePermissionMap:Landroid/util/ArrayMap;

    .line 107
    nop

    .line 108
    invoke-static {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->createReadPermissionToPermissionCategoryMap(Ljava/util/List;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mReadPermissionToPermissionCategoryMap:Landroid/util/ArrayMap;

    .line 109
    nop

    .line 110
    invoke-static {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->createWritePermissionToDataCategoryMap(Ljava/util/List;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mWritePermissionToDataCategoryMap:Landroid/util/ArrayMap;

    .line 112
    nop

    .line 113
    invoke-static {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getDataCategoryToWritePermissionsMap(Ljava/util/List;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mDataCategoryToWritePermissionsMap:Landroid/util/ArrayMap;

    .line 115
    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda16;

    invoke-direct {v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda16;-><init>()V

    .line 116
    invoke-static {v0, v1, v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->toArrayMap(Ljava/util/Collection;Ljava/util/function/Function;Ljava/util/function/Function;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordIdToInternalRecordClassMap:Ljava/util/Map;

    .line 121
    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Landroid/health/connect/HealthConnectManager$LazyHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/health/connect/HealthConnectManager$LazyHolder$$ExternalSyntheticLambda0;-><init>()V

    .line 122
    invoke-static {v0, v1, v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->toArrayMap(Ljava/util/Collection;Ljava/util/function/Function;Ljava/util/function/Function;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordIdToRecordClassMap:Ljava/util/Map;

    .line 126
    new-instance v1, Landroid/health/connect/HealthConnectManager$LazyHolder$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/HealthConnectManager$LazyHolder$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda0;-><init>()V

    .line 127
    invoke-static {v0, v1, v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->toArrayMap(Ljava/util/Collection;Ljava/util/function/Function;Ljava/util/function/Function;)Landroid/util/ArrayMap;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordClassToRecordIdMap:Ljava/util/Map;

    .line 132
    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda4;-><init>()V

    .line 133
    invoke-static {v0, v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->toArraySet(Ljava/util/Collection;Ljava/util/function/Function;)Landroid/util/ArraySet;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mHealthDataCategories:Ljava/util/Set;

    .line 134
    return-void
.end method

.method private static blacklist createPermissionCategoryToReadPermissionMap(Ljava/util/List;)Landroid/util/ArrayMap;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;",
            ">;)",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 322
    .local p0, "descriptors":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;>;"
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda11;-><init>()V

    .line 323
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda3;-><init>()V

    new-instance v2, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda8;-><init>()V

    new-instance v3, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda12;

    invoke-direct {v3}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda12;-><init>()V

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda1;-><init>()V

    .line 325
    invoke-static {v1, v2, v3, v4}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/BinaryOperator;Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v1

    .line 324
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    .line 322
    return-object v0
.end method

.method private static blacklist createPermissionCategoryToWritePermissionMap(Ljava/util/List;)Landroid/util/ArrayMap;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;",
            ">;)",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 334
    .local p0, "descriptors":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;>;"
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda13;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda13;-><init>()V

    .line 335
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda3;-><init>()V

    new-instance v2, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda10;

    invoke-direct {v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda10;-><init>()V

    new-instance v3, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda14;

    invoke-direct {v3}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda14;-><init>()V

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda1;-><init>()V

    .line 337
    invoke-static {v1, v2, v3, v4}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/BinaryOperator;Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v1

    .line 336
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    .line 334
    return-object v0
.end method

.method private static blacklist createReadPermissionToPermissionCategoryMap(Ljava/util/List;)Landroid/util/ArrayMap;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;",
            ">;)",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 346
    .local p0, "descriptors":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;>;"
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda7;-><init>()V

    .line 347
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda8;-><init>()V

    new-instance v2, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda3;-><init>()V

    new-instance v3, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda9;

    invoke-direct {v3}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda9;-><init>()V

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda1;-><init>()V

    .line 349
    invoke-static {v1, v2, v3, v4}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/BinaryOperator;Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v1

    .line 348
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    .line 346
    return-object v0
.end method

.method private static blacklist createRecordIdToPermissionCategoriesMap(Ljava/util/List;)Landroid/util/ArrayMap;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;",
            ">;)",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 306
    .local p0, "descriptors":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;>;"
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda1;-><init>()V

    new-instance v3, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda2;-><init>()V

    .line 317
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v4

    .line 311
    invoke-static {v3, v4}, Ljava/util/stream/Collectors;->flatMapping(Ljava/util/function/Function;Ljava/util/stream/Collector;)Ljava/util/stream/Collector;

    move-result-object v3

    .line 308
    invoke-static {v1, v2, v3}, Ljava/util/stream/Collectors;->groupingBy(Ljava/util/function/Function;Ljava/util/function/Supplier;Ljava/util/stream/Collector;)Ljava/util/stream/Collector;

    move-result-object v1

    .line 307
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArrayMap;

    .line 306
    return-object v0
.end method

.method private static blacklist createWritePermissionToDataCategoryMap(Ljava/util/List;)Landroid/util/ArrayMap;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;",
            ">;)",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 358
    .local p0, "descriptors":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;>;"
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 359
    .local v0, "map":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    .line 360
    .local v2, "descriptor":Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->getPermissionCategories()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_39

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;

    .line 361
    .local v4, "mapping":Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;
    invoke-virtual {v4}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;->writePermission()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->getDataCategory()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 362
    .end local v4    # "mapping":Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor$PermissionCategory;
    goto :goto_1d

    .line 363
    .end local v2    # "descriptor":Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;
    :cond_39
    goto :goto_9

    .line 364
    :cond_3a
    return-object v0
.end method

.method private static blacklist getDataCategoryToWritePermissionsMap(Ljava/util/List;)Landroid/util/ArrayMap;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;",
            ">;)",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 285
    .local p0, "descriptors":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;>;"
    nop

    .line 286
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda4;-><init>()V

    new-instance v2, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda5;-><init>()V

    .line 292
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v3

    .line 290
    invoke-static {v2, v3}, Ljava/util/stream/Collectors;->flatMapping(Ljava/util/function/Function;Ljava/util/stream/Collector;)Ljava/util/stream/Collector;

    move-result-object v2

    .line 288
    invoke-static {v1, v2}, Ljava/util/stream/Collectors;->groupingBy(Ljava/util/function/Function;Ljava/util/stream/Collector;)Ljava/util/stream/Collector;

    move-result-object v1

    .line 287
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 294
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/util/Set<Ljava/lang/String;>;>;"
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 295
    .local v1, "result":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;[Ljava/lang/String;>;"
    new-instance v2, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda6;

    invoke-direct {v2, v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda6;-><init>(Landroid/util/ArrayMap;)V

    invoke-interface {v0, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 296
    return-object v1
.end method

.method public static blacklist getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;
    .registers 1

    .line 72
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->sHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    if-nez v0, :cond_b

    .line 73
    new-instance v0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;-><init>()V

    sput-object v0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->sHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 75
    :cond_b
    sget-object v0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->sHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    return-object v0
.end method

.method private static blacklist getWritePermissionStream(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;)Ljava/util/stream/Stream;
    .registers 3
    .param p0, "descriptor"    # Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;",
            ")",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 300
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->getPermissionCategories()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda10;-><init>()V

    .line 301
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 300
    return-object v0
.end method

.method static synthetic blacklist lambda$createPermissionCategoryToReadPermissionMap$3(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;)Ljava/util/stream/Stream;
    .registers 2
    .param p0, "descriptor"    # Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    .line 323
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->getPermissionCategories()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$createPermissionCategoryToReadPermissionMap$4(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "permission1"    # Ljava/lang/String;
    .param p1, "permission2"    # Ljava/lang/String;

    .line 328
    return-object p0
.end method

.method static synthetic blacklist lambda$createPermissionCategoryToWritePermissionMap$5(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;)Ljava/util/stream/Stream;
    .registers 2
    .param p0, "descriptor"    # Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    .line 335
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->getPermissionCategories()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$createPermissionCategoryToWritePermissionMap$6(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "permission1"    # Ljava/lang/String;
    .param p1, "permission2"    # Ljava/lang/String;

    .line 340
    return-object p0
.end method

.method static synthetic blacklist lambda$createReadPermissionToPermissionCategoryMap$7(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;)Ljava/util/stream/Stream;
    .registers 2
    .param p0, "descriptor"    # Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    .line 347
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->getPermissionCategories()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$createReadPermissionToPermissionCategoryMap$8(Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2
    .param p0, "permission1"    # Ljava/lang/Integer;
    .param p1, "permission2"    # Ljava/lang/Integer;

    .line 352
    return-object p0
.end method

.method static synthetic blacklist lambda$createRecordIdToPermissionCategoriesMap$2(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;)Ljava/util/stream/Stream;
    .registers 3
    .param p0, "descriptor"    # Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    .line 313
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->getPermissionCategories()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings$$ExternalSyntheticLambda3;-><init>()V

    .line 314
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 313
    return-object v0
.end method

.method static synthetic blacklist lambda$getDataCategoryToWritePermissionsMap$1(Landroid/util/ArrayMap;Ljava/lang/Integer;Ljava/util/Set;)V
    .registers 4
    .param p0, "result"    # Landroid/util/ArrayMap;
    .param p1, "k"    # Ljava/lang/Integer;
    .param p2, "v"    # Ljava/util/Set;

    .line 295
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic blacklist lambda$new$0(Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;)Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;
    .registers 1
    .param p0, "descriptor"    # Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    .line 99
    return-object p0
.end method

.method public static blacklist resetInstanceForTesting()V
    .registers 1

    .line 85
    new-instance v0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;-><init>()V

    sput-object v0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->sHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 86
    return-void
.end method

.method private static blacklist toArrayMap(Ljava/util/Collection;Ljava/util/function/Function;Ljava/util/function/Function;)Landroid/util/ArrayMap;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Ljava/util/function/Function<",
            "TT;TK;>;",
            "Ljava/util/function/Function<",
            "TT;TV;>;)",
            "Landroid/util/ArrayMap<",
            "TK;TV;>;"
        }
    .end annotation

    .line 369
    .local p0, "collection":Ljava/util/Collection;, "Ljava/util/Collection<TT;>;"
    .local p1, "keyFunc":Ljava/util/function/Function;, "Ljava/util/function/Function<TT;TK;>;"
    .local p2, "valueFunc":Ljava/util/function/Function;, "Ljava/util/function/Function<TT;TV;>;"
    new-instance v0, Landroid/util/ArrayMap;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 371
    .local v0, "map":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<TK;TV;>;"
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 372
    .local v2, "item":Ljava/lang/Object;, "TT;"
    invoke-interface {p1, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 373
    .local v3, "key":Ljava/lang/Object;, "TK;"
    invoke-interface {p2, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 374
    .local v4, "value":Ljava/lang/Object;, "TV;"
    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    .end local v2    # "item":Ljava/lang/Object;, "TT;"
    .end local v3    # "key":Ljava/lang/Object;, "TK;"
    .end local v4    # "value":Ljava/lang/Object;, "TV;"
    goto :goto_d

    .line 377
    :cond_23
    return-object v0
.end method

.method private static blacklist toArraySet(Ljava/util/Collection;Ljava/util/function/Function;)Landroid/util/ArraySet;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Ljava/util/function/Function<",
            "TT;TR;>;)",
            "Landroid/util/ArraySet<",
            "TR;>;"
        }
    .end annotation

    .line 381
    .local p0, "collection":Ljava/util/Collection;, "Ljava/util/Collection<TT;>;"
    .local p1, "mapFunc":Ljava/util/function/Function;, "Ljava/util/function/Function<TT;TR;>;"
    new-instance v0, Landroid/util/ArraySet;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(I)V

    .line 383
    .local v0, "set":Landroid/util/ArraySet;, "Landroid/util/ArraySet<TR;>;"
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 384
    .local v2, "item":Ljava/lang/Object;, "TT;"
    invoke-interface {p1, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 385
    .end local v2    # "item":Ljava/lang/Object;, "TT;"
    goto :goto_d

    .line 387
    :cond_1f
    return-object v0
.end method


# virtual methods
.method public blacklist getAllHealthDataCategories()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 280
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mHealthDataCategories:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getAllRecordTypeIdentifiers()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 142
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordIdToDescriptorMap:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getHealthDataCategoryForWritePermission(Ljava/lang/String;)I
    .registers 4
    .param p1, "permissionName"    # Ljava/lang/String;

    .line 190
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->healthConnectMappingsFollowUp()Z

    move-result v0

    if-nez v0, :cond_b

    .line 191
    invoke-static {p1}, Landroid/health/connect/HealthPermissions;->getHealthDataCategoryForWritePermission(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 193
    :cond_b
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mWritePermissionToDataCategoryMap:Landroid/util/ArrayMap;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public blacklist getHealthPermissionCategoriesForRecordType(I)Ljava/util/Set;
    .registers 5
    .param p1, "recordType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 264
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordIdToPermissionCategoriesMap:Landroid/util/ArrayMap;

    .line 265
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported record type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 264
    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getHealthPermissionCategoryForReadPermission(Ljava/lang/String;)I
    .registers 4
    .param p1, "permissionName"    # Ljava/lang/String;

    .line 203
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mReadPermissionToPermissionCategoryMap:Landroid/util/ArrayMap;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public blacklist getHealthReadPermission(I)Ljava/lang/String;
    .registers 5
    .param p1, "permissionCategory"    # I

    .line 171
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mPermissionCategoryToReadPermissionMap:Landroid/util/ArrayMap;

    .line 172
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Read permissions not found for permission category:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 171
    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getHealthWritePermission(I)Ljava/lang/String;
    .registers 5
    .param p1, "permissionCategory"    # I

    .line 178
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mPermissionCategoryToWritePermissionMap:Landroid/util/ArrayMap;

    .line 179
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Write permissions not found for permission category:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 178
    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getRecordCategoryForRecordType(I)I
    .registers 5
    .param p1, "recordType"    # I

    .line 272
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordIdToDescriptorMap:Landroid/util/ArrayMap;

    .line 273
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported record type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 272
    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;

    .line 275
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/utils/DataTypeDescriptor;->getDataCategory()I

    move-result v0

    .line 272
    return v0
.end method

.method public blacklist getRecordIdToExternalRecordClassMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;"
        }
    .end annotation

    .line 243
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordIdToRecordClassMap:Ljava/util/Map;

    return-object v0
.end method

.method public blacklist getRecordIdToInternalRecordClassMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;>;>;"
        }
    .end annotation

    .line 238
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordIdToInternalRecordClassMap:Ljava/util/Map;

    return-object v0
.end method

.method public blacklist getRecordType(Ljava/lang/Class;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;)I"
        }
    .end annotation

    .line 249
    .local p1, "recordClass":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordClassToRecordIdMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public blacklist getWriteHealthPermissionsFor(I)[Ljava/lang/String;
    .registers 5
    .param p1, "dataCategory"    # I

    .line 231
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mDataCategoryToWritePermissionsMap:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getWritePermissionForReadPermission(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "readPermission"    # Ljava/lang/String;

    .line 215
    const-string v0, "android.permission.health.READ_EXERCISE_ROUTES"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 216
    const-string v0, "android.permission.health.WRITE_EXERCISE_ROUTE"

    return-object v0

    .line 218
    :cond_b
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getHealthPermissionCategoryForReadPermission(Ljava/lang/String;)I

    move-result v0

    .line 219
    .local v0, "permissionCategory":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_14

    .line 220
    const/4 v1, 0x0

    return-object v1

    .line 223
    :cond_14
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getHealthWritePermission(I)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public blacklist hasRecordType(Ljava/lang/Class;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;)Z"
        }
    .end annotation

    .line 254
    .local p1, "recordClass":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mRecordClassToRecordIdMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFitnessPermission(Ljava/lang/String;)Z
    .registers 3
    .param p1, "permissionName"    # Ljava/lang/String;

    .line 166
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->isReadPermission(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->isWritePermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method public blacklist isReadPermission(Ljava/lang/String;)Z
    .registers 3
    .param p1, "permissionName"    # Ljava/lang/String;

    .line 158
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mReadPermissionToPermissionCategoryMap:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isWritePermission(Ljava/lang/String;)Z
    .registers 3
    .param p1, "permissionName"    # Ljava/lang/String;

    .line 150
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->mWritePermissionToDataCategoryMap:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
