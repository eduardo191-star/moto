.class public final Landroid/health/connect/AggregateResult;
.super Ljava/lang/Object;
.source "AggregateResult.java"

# interfaces
.implements Landroid/health/connect/internal/PackageNameMasker;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/health/connect/internal/PackageNameMasker<",
        "Landroid/health/connect/AggregateResult<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private final blacklist mDataOrigins:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mResult:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final blacklist mZoneOffset:Ljava/time/ZoneOffset;


# direct methods
.method public constructor blacklist <init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V
    .registers 4
    .param p2, "zoneOffset"    # Ljava/time/ZoneOffset;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/time/ZoneOffset;",
            "Ljava/util/Set<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;)V"
        }
    .end annotation

    .line 44
    .local p0, "this":Landroid/health/connect/AggregateResult;, "Landroid/health/connect/AggregateResult<TT;>;"
    .local p1, "result":Ljava/lang/Object;, "TT;"
    .local p3, "dataOrigins":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/datatypes/DataOrigin;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Landroid/health/connect/AggregateResult;->mResult:Ljava/lang/Object;

    .line 46
    iput-object p2, p0, Landroid/health/connect/AggregateResult;->mZoneOffset:Ljava/time/ZoneOffset;

    .line 47
    iput-object p3, p0, Landroid/health/connect/AggregateResult;->mDataOrigins:Ljava/util/Set;

    .line 48
    return-void
.end method

.method public static blacklist convertDataOrigins(Ljava/util/List;)Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;"
        }
    .end annotation

    .line 83
    .local p0, "packageNameList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 85
    .local v0, "result":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/datatypes/DataOrigin;>;"
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 86
    .local v2, "packageName":Ljava/lang/String;
    new-instance v3, Landroid/health/connect/datatypes/DataOrigin$Builder;

    invoke-direct {v3}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    invoke-virtual {v3, v2}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 87
    .end local v2    # "packageName":Ljava/lang/String;
    goto :goto_9

    .line 88
    :cond_26
    return-object v0
.end method

.method static synthetic blacklist lambda$toMasked$0(Ljava/util/function/Function;Landroid/health/connect/datatypes/DataOrigin;)Landroid/health/connect/datatypes/DataOrigin;
    .registers 4
    .param p0, "packageMasker"    # Ljava/util/function/Function;
    .param p1, "origin"    # Landroid/health/connect/datatypes/DataOrigin;

    .line 98
    new-instance v0, Landroid/health/connect/datatypes/DataOrigin$Builder;

    invoke-direct {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    .line 101
    invoke-virtual {p1}, Landroid/health/connect/datatypes/DataOrigin;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 100
    invoke-interface {p0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 99
    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    move-result-object v0

    .line 98
    return-object v0
.end method


# virtual methods
.method public blacklist getDataOrigins()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/health/connect/datatypes/DataOrigin;",
            ">;"
        }
    .end annotation

    .line 70
    .local p0, "this":Landroid/health/connect/AggregateResult;, "Landroid/health/connect/AggregateResult<TT;>;"
    iget-object v0, p0, Landroid/health/connect/AggregateResult;->mDataOrigins:Ljava/util/Set;

    return-object v0
.end method

.method blacklist getResult()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 78
    .local p0, "this":Landroid/health/connect/AggregateResult;, "Landroid/health/connect/AggregateResult<TT;>;"
    iget-object v0, p0, Landroid/health/connect/AggregateResult;->mResult:Ljava/lang/Object;

    return-object v0
.end method

.method public blacklist getZoneOffset()Ljava/time/ZoneOffset;
    .registers 2

    .line 64
    .local p0, "this":Landroid/health/connect/AggregateResult;, "Landroid/health/connect/AggregateResult<TT;>;"
    iget-object v0, p0, Landroid/health/connect/AggregateResult;->mZoneOffset:Ljava/time/ZoneOffset;

    return-object v0
.end method

.method public blacklist putToParcel(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 51
    .local p0, "this":Landroid/health/connect/AggregateResult;, "Landroid/health/connect/AggregateResult<TT;>;"
    iget-object v0, p0, Landroid/health/connect/AggregateResult;->mResult:Ljava/lang/Object;

    instance-of v0, v0, Ljava/lang/Long;

    .line 53
    iget-object v1, p0, Landroid/health/connect/AggregateResult;->mResult:Ljava/lang/Object;

    .line 51
    if-eqz v0, :cond_12

    .line 52
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    goto :goto_21

    .line 53
    :cond_12
    instance-of v0, v1, Ljava/lang/Double;

    if-eqz v0, :cond_21

    .line 54
    iget-object v0, p0, Landroid/health/connect/AggregateResult;->mResult:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 56
    :cond_21
    :goto_21
    return-void
.end method

.method public blacklist toMasked(Ljava/util/function/Function;)Landroid/health/connect/AggregateResult;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/AggregateResult<",
            "TT;>;"
        }
    .end annotation

    .line 94
    .local p0, "this":Landroid/health/connect/AggregateResult;, "Landroid/health/connect/AggregateResult<TT;>;"
    .local p1, "packageMasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Landroid/health/connect/AggregateResult;->mDataOrigins:Ljava/util/Set;

    .line 95
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/AggregateResult$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Landroid/health/connect/AggregateResult$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Function;)V

    .line 96
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 103
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 105
    .local v0, "maskedOrigins":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/datatypes/DataOrigin;>;"
    new-instance v1, Landroid/health/connect/AggregateResult;

    iget-object v2, p0, Landroid/health/connect/AggregateResult;->mResult:Ljava/lang/Object;

    iget-object v3, p0, Landroid/health/connect/AggregateResult;->mZoneOffset:Ljava/time/ZoneOffset;

    invoke-direct {v1, v2, v3, v0}, Landroid/health/connect/AggregateResult;-><init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V

    return-object v1
.end method

.method public bridge synthetic blacklist toMasked(Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 38
    .local p0, "this":Landroid/health/connect/AggregateResult;, "Landroid/health/connect/AggregateResult<TT;>;"
    invoke-virtual {p0, p1}, Landroid/health/connect/AggregateResult;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/AggregateResult;

    move-result-object p1

    return-object p1
.end method
