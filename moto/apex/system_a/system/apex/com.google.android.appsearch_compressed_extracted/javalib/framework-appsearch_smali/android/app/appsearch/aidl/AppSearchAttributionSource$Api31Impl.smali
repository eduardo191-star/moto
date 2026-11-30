.class final Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/aidl/AppSearchAttributionSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Api31Impl"
.end annotation


# instance fields
.field private final blacklist mAttributionSource:Landroid/content/AttributionSource;

.field private final blacklist mPid:I


# direct methods
.method constructor blacklist <init>(Landroid/content/AttributionSource;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 5
    .line 6
    iput p2, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;->mPid:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public blacklist getAttributionSource()Landroid/content/AttributionSource;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public blacklist getPid()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;->mPid:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getUid()I
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/AppSearchAttributionSource$Api31Impl;->mAttributionSource:Landroid/content/AttributionSource;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/AttributionSource;->getUid()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method
