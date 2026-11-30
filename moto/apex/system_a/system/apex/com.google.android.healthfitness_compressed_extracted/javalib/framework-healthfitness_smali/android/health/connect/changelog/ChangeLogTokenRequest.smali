.class public final Landroid/health/connect/changelog/ChangeLogTokenRequest;
.super Ljava/lang/Object;
.source "ChangeLogTokenRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/changelog/ChangeLogTokenRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mMedicalResourceTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPackageNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRecordTypeIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 85
    new-instance v0, Landroid/health/connect/changelog/ChangeLogTokenRequest$1;

    invoke-direct {v0}, Landroid/health/connect/changelog/ChangeLogTokenRequest$1;-><init>()V

    sput-object v0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 9
    .param p1, "in"    # Landroid/os/Parcel;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 71
    .local v0, "recordTypeIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_f
    if-ge v4, v2, :cond_1d

    aget v5, v1, v4

    .line 72
    .local v5, "recordTypeId":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 71
    .end local v5    # "recordTypeId":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 74
    :cond_1d
    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mRecordTypeIds:Ljava/util/Set;

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Set;->copyOf(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mPackageNames:Ljava/util/Set;

    .line 77
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 78
    .local v1, "medicalResourceTypes":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    array-length v4, v2

    :goto_33
    if-ge v3, v4, :cond_41

    aget v5, v2, v3

    .line 79
    .local v5, "resourceType":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 78
    .end local v5    # "resourceType":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    .line 81
    :cond_41
    iput-object v1, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mMedicalResourceTypes:Ljava/util/Set;

    .line 82
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/changelog/ChangeLogTokenRequest-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/changelog/ChangeLogTokenRequest;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 61
    .local p1, "packageNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local p2, "recordTypeIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .local p3, "medicalResourceTypes":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    invoke-static {p2, p3}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->validate(Ljava/util/Set;Ljava/util/Set;)V

    .line 64
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mPackageNames:Ljava/util/Set;

    .line 65
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mRecordTypeIds:Ljava/util/Set;

    .line 66
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mMedicalResourceTypes:Ljava/util/Set;

    .line 67
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Landroid/health/connect/changelog/ChangeLogTokenRequest-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/health/connect/changelog/ChangeLogTokenRequest;-><init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method static synthetic blacklist lambda$getDataOriginFilters$0(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin;
    .registers 2
    .param p0, "packageName"    # Ljava/lang/String;

    .line 102
    new-instance v0, Landroid/health/connect/datatypes/DataOrigin$Builder;

    invoke-direct {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    invoke-virtual {v0, p0}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$validate$1(Ljava/util/Set;Ljava/lang/Integer;)V
    .registers 4
    .param p0, "allRecordTypeIdentifiers"    # Ljava/util/Set;
    .param p1, "recordTypeId"    # Ljava/lang/Integer;

    .line 293
    nop

    .line 294
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-class v1, Landroid/health/connect/datatypes/RecordTypeIdentifier$RecordType;

    .line 296
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 293
    invoke-static {v0, p0, v1}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateIntDefValue(ILjava/util/Set;Ljava/lang/String;)V

    return-void
.end method

.method private blacklist toIntArray(Ljava/util/Collection;)[I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;)[I"
        }
    .end annotation

    .line 146
    .local p1, "collection":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Integer;>;"
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/DeleteMedicalResourcesRequest$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Landroid/health/connect/DeleteMedicalResourcesRequest$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v0

    return-object v0
.end method

.method private static blacklist validate(Ljava/util/Set;Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 274
    .local p0, "recordTypeIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .local p1, "medicalResourceTypes":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 275
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_1b

    .line 276
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "At least one Record type or Medical Resource type must be set"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 278
    :cond_1b
    :goto_1b
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_36

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_36

    .line 279
    :cond_28
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Record types and Medical Resource types can\'t both be set"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 283
    :cond_30
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5d

    .line 290
    :cond_36
    :goto_36
    :try_start_36
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v0

    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getAllRecordTypeIdentifiers()Ljava/util/Set;

    move-result-object v0

    .line 291
    .local v0, "allRecordTypeIdentifiers":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    new-instance v1, Landroid/health/connect/changelog/ChangeLogTokenRequest$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Landroid/health/connect/changelog/ChangeLogTokenRequest$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-interface {p0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 297
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v1

    if-eqz v1, :cond_54

    .line 298
    new-instance v1, Landroid/health/connect/DeleteMedicalResourcesRequest$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/DeleteMedicalResourcesRequest$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V
    :try_end_54
    .catch Ljava/lang/IllegalArgumentException; {:try_start_36 .. :try_end_54} :catch_56

    .line 302
    .end local v0    # "allRecordTypeIdentifiers":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    :cond_54
    nop

    .line 303
    return-void

    .line 300
    :catch_56
    move-exception v0

    .line 301
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 284
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :cond_5d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Requested record types must not be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 134
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "o"    # Ljava/lang/Object;

    .line 151
    instance-of v0, p1, Landroid/health/connect/changelog/ChangeLogTokenRequest;

    const/4 v1, 0x0

    if-eqz v0, :cond_2a

    move-object v0, p1

    check-cast v0, Landroid/health/connect/changelog/ChangeLogTokenRequest;

    .line 152
    .local v0, "that":Landroid/health/connect/changelog/ChangeLogTokenRequest;
    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mPackageNames:Ljava/util/Set;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mPackageNames:Ljava/util/Set;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mRecordTypeIds:Ljava/util/Set;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mRecordTypeIds:Ljava/util/Set;

    .line 153
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mMedicalResourceTypes:Ljava/util/Set;

    iget-object v3, v0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mMedicalResourceTypes:Ljava/util/Set;

    .line 154
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/4 v1, 0x1

    goto :goto_29

    :cond_28
    nop

    .line 152
    :goto_29
    return v1

    .line 151
    .end local v0    # "that":Landroid/health/connect/changelog/ChangeLogTokenRequest;
    :cond_2a
    return v1
.end method

.method public whitelist getDataOriginFilters()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mPackageNames:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/changelog/ChangeLogTokenRequest$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Landroid/health/connect/changelog/ChangeLogTokenRequest$$ExternalSyntheticLambda1;-><init>()V

    .line 102
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 103
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 101
    return-object v0
.end method

.method public whitelist getMedicalResourceTypes()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 129
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mMedicalResourceTypes:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getPackageNamesToFilter()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mPackageNames:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getRecordTypeIds()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mRecordTypeIds:Ljava/util/Set;

    return-object v0
.end method

.method public whitelist getRecordTypes()Ljava/util/Set;
    .registers 4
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

    .line 109
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v0

    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    move-result-object v0

    .line 110
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;>;"
    iget-object v1, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mRecordTypeIds:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/health/connect/aidl/ActivityDatesRequestParcel$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Landroid/health/connect/aidl/ActivityDatesRequestParcel$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    return-object v1
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 159
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mPackageNames:Ljava/util/Set;

    iget-object v1, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mRecordTypeIds:Ljava/util/Set;

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mMedicalResourceTypes:Ljava/util/Set;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/changelog/ChangeLogTokenRequest;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/changelog/ChangeLogTokenRequest;"
        }
    .end annotation

    .line 165
    .local p1, "packageUnmasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Landroid/health/connect/changelog/ChangeLogTokenRequest;

    iget-object v1, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mPackageNames:Ljava/util/Set;

    .line 166
    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mRecordTypeIds:Ljava/util/Set;

    iget-object v3, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mMedicalResourceTypes:Ljava/util/Set;

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/changelog/ChangeLogTokenRequest;-><init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    .line 165
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 139
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mRecordTypeIds:Ljava/util/Set;

    invoke-direct {p0, v0}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 140
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mPackageNames:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 141
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest;->mMedicalResourceTypes:Ljava/util/Set;

    invoke-direct {p0, v0}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 142
    return-void
.end method
