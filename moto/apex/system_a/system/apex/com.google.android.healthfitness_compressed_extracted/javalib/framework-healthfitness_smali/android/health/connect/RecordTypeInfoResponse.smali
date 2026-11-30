.class public Landroid/health/connect/RecordTypeInfoResponse;
.super Ljava/lang/Object;
.source "RecordTypeInfoResponse.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# instance fields
.field private final blacklist mContributingPackages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDataCategory:I

.field private final blacklist mPermissionCategories:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(IILjava/util/List;)V
    .registers 5
    .param p1, "permissionCategory"    # I
    .param p2, "dataCategory"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 56
    .local p3, "contributingPackages":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/DataOrigin;>;"
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Landroid/health/connect/RecordTypeInfoResponse;-><init>(Ljava/util/Set;ILjava/util/List;)V

    .line 57
    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/Set;ILjava/util/List;)V
    .registers 4
    .param p2, "dataCategory"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;I",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;)V"
        }
    .end annotation

    .line 63
    .local p1, "permissionCategories":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .local p3, "contributingPackages":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/DataOrigin;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Landroid/health/connect/RecordTypeInfoResponse;->mPermissionCategories:Ljava/util/Set;

    .line 65
    iput p2, p0, Landroid/health/connect/RecordTypeInfoResponse;->mDataCategory:I

    .line 66
    iput-object p3, p0, Landroid/health/connect/RecordTypeInfoResponse;->mContributingPackages:Ljava/util/List;

    .line 67
    return-void
.end method


# virtual methods
.method public whitelist getContributingPackages()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Landroid/health/connect/RecordTypeInfoResponse;->mContributingPackages:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getDataCategory()I
    .registers 2

    .line 95
    iget v0, p0, Landroid/health/connect/RecordTypeInfoResponse;->mDataCategory:I

    return v0
.end method

.method public whitelist getPermissionCategories()[I
    .registers 3

    .line 89
    iget-object v0, p0, Landroid/health/connect/RecordTypeInfoResponse;->mPermissionCategories:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/DeleteMedicalResourcesRequest$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Landroid/health/connect/DeleteMedicalResourcesRequest$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v0

    return-object v0
.end method

.method public whitelist getPermissionCategory()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 79
    iget-object v0, p0, Landroid/health/connect/RecordTypeInfoResponse;->mPermissionCategories:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method
