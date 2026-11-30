.class public final Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;
.super Ljava/lang/Object;
.source "ChangeLogTokenRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/changelog/ChangeLogTokenRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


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
.method public constructor whitelist <init>()V
    .registers 2

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 177
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mRecordTypes:Ljava/util/Set;

    .line 179
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mPackageNames:Ljava/util/Set;

    .line 180
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    return-void
.end method

.method static synthetic blacklist lambda$build$0(Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;Ljava/lang/Class;)Z
    .registers 3
    .param p0, "mappings"    # Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;
    .param p1, "recordClass"    # Ljava/lang/Class;

    .line 243
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->hasRecordType(Ljava/lang/Class;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method


# virtual methods
.method public whitelist addDataOriginFilter(Landroid/health/connect/datatypes/DataOrigin;)Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;
    .registers 4
    .param p1, "dataOriginFilter"    # Landroid/health/connect/datatypes/DataOrigin;

    .line 205
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mPackageNames:Ljava/util/Set;

    invoke-virtual {p1}, Landroid/health/connect/datatypes/DataOrigin;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 208
    return-object p0
.end method

.method public whitelist addMedicalResourceType(I)Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;
    .registers 4
    .param p1, "medicalResourceType"    # I

    .line 219
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mRecordTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 223
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 224
    return-object p0

    .line 220
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Record types and Medical Resource types can\'t both be set"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist addRecordType(Ljava/lang/Class;)Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;)",
            "Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;"
        }
    .end annotation

    .line 189
    .local p1, "recordType":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_1a

    .line 191
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Record types and Medical Resource types can\'t both be set"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 195
    :cond_1a
    :goto_1a
    iget-object v0, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mRecordTypes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 196
    return-object p0
.end method

.method public whitelist build()Landroid/health/connect/changelog/ChangeLogTokenRequest;
    .registers 8

    .line 238
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    move-result-object v0

    .line 241
    .local v0, "mappings":Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;
    iget-object v1, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mRecordTypes:Ljava/util/Set;

    .line 242
    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder$$ExternalSyntheticLambda0;-><init>(Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;)V

    .line 243
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder$$ExternalSyntheticLambda1;-><init>()V

    .line 244
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 245
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 246
    .local v1, "invalidRecordTypes":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_53

    .line 251
    iget-object v2, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mRecordTypes:Ljava/util/Set;

    .line 252
    invoke-interface {v2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Landroid/health/connect/aidl/ActivityDatesRequestParcel$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0}, Landroid/health/connect/aidl/ActivityDatesRequestParcel$$ExternalSyntheticLambda1;-><init>(Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;)V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    .line 253
    .local v2, "recordTypeIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    new-instance v3, Landroid/health/connect/changelog/ChangeLogTokenRequest;

    iget-object v4, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mPackageNames:Ljava/util/Set;

    iget-object v5, p0, Landroid/health/connect/changelog/ChangeLogTokenRequest$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    const/4 v6, 0x0

    invoke-direct {v3, v4, v2, v5, v6}, Landroid/health/connect/changelog/ChangeLogTokenRequest;-><init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Landroid/health/connect/changelog/ChangeLogTokenRequest-IA;)V

    return-object v3

    .line 247
    .end local v2    # "recordTypeIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    :cond_53
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Requested record types must not contain any of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
