.class public final Landroid/app/appsearch/aidl/AppSearchAttributionSource;
.super Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;,
        Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;,
        Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api19Impl;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/app/appsearch/aidl/AppSearchAttributionSource;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist INVALID_PID:I = -0x1


# instance fields
.field private final blacklist mAttributionSource:Landroid/content/AttributionSource;

.field private final blacklist mCallingPackageName:Ljava/lang/String;

.field private blacklist mCallingPid:I

.field private final blacklist mCallingUid:I

.field private final blacklist mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/app/appsearch/aidl/AppSearchAttributionSourceCreator;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/aidl/AppSearchAttributionSourceCreator;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method private constructor blacklist <init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;)V
    .registers 3

    .line 50
    invoke-direct {p0}, Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;-><init>()V

    .line 51
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    iput-object p1, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    .line 52
    invoke-interface {p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    iput-object v0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mAttributionSource:Landroid/content/AttributionSource;

    .line 53
    invoke-interface {p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingPackageName:Ljava/lang/String;

    .line 54
    invoke-interface {p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getUid()I

    move-result v0

    iput v0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingUid:I

    .line 55
    invoke-interface {p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getPid()I

    move-result p1

    iput p1, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingPid:I

    return-void
.end method

.method constructor blacklist <init>(Landroid/content/AttributionSource;Ljava/lang/String;II)V
    .registers 5

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mAttributionSource:Landroid/content/AttributionSource;

    .line 5
    .line 6
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    iput-object p2, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingPackageName:Ljava/lang/String;

    .line 10
    .line 11
    iput p3, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingUid:I

    .line 12
    .line 13
    iput p4, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingPid:I

    .line 14
    .line 15
    if-eqz p1, :cond_18

    .line 16
    .line 17
    new-instance p2, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;

    .line 18
    .line 19
    invoke-direct {p2, p1, p4}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;-><init>(Landroid/content/AttributionSource;I)V

    .line 20
    .line 21
    .line 22
    iput-object p2, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    .line 23
    .line 24
    return-void

    .line 25
    :cond_18
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    if-nez p1, :cond_21

    .line 30
    .line 31
    const/4 p1, -0x1

    .line 32
    iput p1, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingPid:I

    .line 33
    .line 34
    :cond_21
    new-instance p1, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api19Impl;

    .line 35
    .line 36
    iget p4, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingPid:I

    .line 37
    .line 38
    invoke-direct {p1, p2, p3, p4}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api19Impl;-><init>(Ljava/lang/String;II)V

    .line 39
    .line 40
    .line 41
    invoke-static {p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api19Impl;->-$$Nest$menforceCallingUid(Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api19Impl;)V

    .line 42
    .line 43
    .line 44
    invoke-static {p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api19Impl;->-$$Nest$menforceCallingPid(Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api19Impl;)V

    .line 45
    .line 46
    .line 47
    iput-object p1, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    .line 48
    .line 49
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;II)V
    .registers 5

    .line 56
    invoke-direct {p0}, Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;-><init>()V

    .line 57
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingPackageName:Ljava/lang/String;

    .line 58
    iput p2, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingUid:I

    .line 59
    iput p3, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingPid:I

    .line 60
    new-instance v0, Landroid/content/AttributionSource$Builder;

    invoke-direct {v0, p2}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    .line 61
    invoke-virtual {v0, p1}, Landroid/content/AttributionSource$Builder;->setPackageName(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    move-result-object p1

    .line 62
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-lt p2, v0, :cond_1e

    .line 63
    invoke-virtual {p1, p3}, Landroid/content/AttributionSource$Builder;->setPid(I)Landroid/content/AttributionSource$Builder;

    .line 64
    :cond_1e
    invoke-virtual {p1}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    move-result-object p1

    iput-object p1, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mAttributionSource:Landroid/content/AttributionSource;

    .line 65
    new-instance p2, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;

    iget p3, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCallingPid:I

    invoke-direct {p2, p1, p3}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;-><init>(Landroid/content/AttributionSource;I)V

    iput-object p2, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    return-void
.end method

.method public static blacklist createAttributionSource(Landroid/content/Context;I)Landroid/app/appsearch/aidl/AppSearchAttributionSource;
    .registers 2

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p0, p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->toAppSearchAttributionSource(Landroid/content/AttributionSource;I)Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method private static blacklist toAppSearchAttributionSource(Landroid/content/AttributionSource;I)Landroid/app/appsearch/aidl/AppSearchAttributionSource;
    .registers 4

    .line 1
    new-instance v0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 2
    .line 3
    new-instance v1, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;

    .line 4
    .line 5
    invoke-direct {v1, p0, p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;-><init>(Landroid/content/AttributionSource;I)V

    .line 6
    .line 7
    .line 8
    invoke-direct {v0, v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;)V

    .line 9
    .line 10
    .line 11
    return-object v0
.end method

.method private static blacklist toAppSearchAttributionSource(Ljava/lang/String;II)Landroid/app/appsearch/aidl/AppSearchAttributionSource;
    .registers 5

    .line 12
    new-instance v0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    new-instance v1, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api19Impl;

    invoke-direct {v1, p0, p1, p2}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api19Impl;-><init>(Ljava/lang/String;II)V

    invoke-direct {v0, v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;)V

    return-object v0
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p1, :cond_2e

    .line 3
    .line 4
    instance-of v1, p1, Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 5
    .line 6
    if-nez v1, :cond_8

    .line 7
    .line 8
    goto :goto_2e

    .line 9
    :cond_8
    check-cast p1, Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 10
    .line 11
    iget-object v1, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    .line 12
    .line 13
    invoke-interface {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getAttributionSource()Landroid/content/AttributionSource;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getAttributionSource()Landroid/content/AttributionSource;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-eqz v1, :cond_2e

    .line 32
    .line 33
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPid()I

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    iget-object p0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    .line 38
    .line 39
    invoke-interface {p0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getPid()I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    if-ne p1, p0, :cond_2e

    .line 44
    .line 45
    const/4 p0, 0x1

    .line 46
    return p0

    .line 47
    :cond_2e
    :goto_2e
    return v0
.end method

.method public blacklist getAttributionSource()Landroid/content/AttributionSource;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getAttributionSource()Landroid/content/AttributionSource;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getPackageName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public blacklist getPid()I
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getPid()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public blacklist getUid()I
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getUid()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public whitelist test-api hashCode()I
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->mCompat:Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;

    .line 2
    .line 3
    invoke-interface {p0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;->getAttributionSource()Landroid/content/AttributionSource;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Landroid/app/appsearch/aidl/AppSearchAttributionSourceCreator;->writeToParcel(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/Parcel;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
