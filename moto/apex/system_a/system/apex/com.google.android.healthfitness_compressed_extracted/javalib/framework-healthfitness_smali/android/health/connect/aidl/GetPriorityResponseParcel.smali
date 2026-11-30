.class public final Landroid/health/connect/aidl/GetPriorityResponseParcel;
.super Ljava/lang/Object;
.source "GetPriorityResponseParcel.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/health/connect/internal/PackageNameMasker;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable;",
        "Landroid/health/connect/internal/PackageNameMasker<",
        "Landroid/health/connect/aidl/GetPriorityResponseParcel;",
        ">;"
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/aidl/GetPriorityResponseParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mPackagesInPriorityOrder:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 33
    new-instance v0, Landroid/health/connect/aidl/GetPriorityResponseParcel$1;

    invoke-direct {v0}, Landroid/health/connect/aidl/GetPriorityResponseParcel$1;-><init>()V

    sput-object v0, Landroid/health/connect/aidl/GetPriorityResponseParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;)V
    .registers 4
    .param p1, "fetchDataOriginsPriorityOrderResponse"    # Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    nop

    .line 58
    invoke-virtual {p1}, Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;->getDataOriginsPriorityOrder()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/aidl/AggregateDataRequestParcel$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/aidl/AggregateDataRequestParcel$$ExternalSyntheticLambda0;-><init>()V

    .line 59
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 60
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroid/health/connect/aidl/GetPriorityResponseParcel;->mPackagesInPriorityOrder:Ljava/util/List;

    .line 61
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/aidl/GetPriorityResponseParcel;->mPackagesInPriorityOrder:Ljava/util/List;

    .line 49
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/aidl/GetPriorityResponseParcel-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/aidl/GetPriorityResponseParcel;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 51
    .local p1, "packagesInPriorityOrder":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-static {p1}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/aidl/GetPriorityResponseParcel;->mPackagesInPriorityOrder:Ljava/util/List;

    .line 53
    return-void
.end method

.method static synthetic blacklist lambda$getPriorityResponse$0(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin;
    .registers 2
    .param p0, "packageName"    # Ljava/lang/String;

    .line 68
    new-instance v0, Landroid/health/connect/datatypes/DataOrigin$Builder;

    invoke-direct {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    .line 69
    invoke-virtual {v0, p0}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    move-result-object v0

    .line 70
    invoke-virtual {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    move-result-object v0

    .line 68
    return-object v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 76
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getPriorityResponse()Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;
    .registers 4

    .line 64
    new-instance v0, Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;

    iget-object v1, p0, Landroid/health/connect/aidl/GetPriorityResponseParcel;->mPackagesInPriorityOrder:Ljava/util/List;

    .line 65
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/health/connect/aidl/GetPriorityResponseParcel$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/health/connect/aidl/GetPriorityResponseParcel$$ExternalSyntheticLambda0;-><init>()V

    .line 66
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 71
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-direct {v0, v1}, Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;-><init>(Ljava/util/List;)V

    .line 64
    return-object v0
.end method

.method public blacklist toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/GetPriorityResponseParcel;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/aidl/GetPriorityResponseParcel;"
        }
    .end annotation

    .line 87
    .local p1, "packageMasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Landroid/health/connect/aidl/GetPriorityResponseParcel;

    iget-object v1, p0, Landroid/health/connect/aidl/GetPriorityResponseParcel;->mPackagesInPriorityOrder:Ljava/util/List;

    .line 88
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/health/connect/aidl/GetPriorityResponseParcel;-><init>(Ljava/util/List;)V

    .line 87
    return-object v0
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

    .line 31
    invoke-virtual {p0, p1}, Landroid/health/connect/aidl/GetPriorityResponseParcel;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/GetPriorityResponseParcel;

    move-result-object p1

    return-object p1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 81
    iget-object v0, p0, Landroid/health/connect/aidl/GetPriorityResponseParcel;->mPackagesInPriorityOrder:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 82
    return-void
.end method
