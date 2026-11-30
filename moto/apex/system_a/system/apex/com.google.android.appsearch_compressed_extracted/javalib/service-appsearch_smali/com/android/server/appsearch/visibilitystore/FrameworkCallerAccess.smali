.class public final Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;
.super Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

.field public final mCallerHasSystemAccess:Z

.field public final mIsForEnterprise:Z


# direct methods
.method public constructor <init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;ZZ)V
    .registers 5

    .line 1
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iput-object p1, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 9
    .line 10
    iput-boolean p2, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mCallerHasSystemAccess:Z

    .line 11
    .line 12
    iput-boolean p3, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mIsForEnterprise:Z

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final doesCallerHaveSelfAccess()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mIsForEnterprise:Z

    .line 2
    .line 3
    xor-int/lit8 p0, p0, 0x1

    .line 4
    .line 5
    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    instance-of v1, p1, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_a

    .line 9
    .line 10
    return v2

    .line 11
    :cond_a
    move-object v1, p1

    .line 12
    check-cast v1, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 13
    .line 14
    invoke-super {p0, p1}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    if-eqz p1, :cond_2a

    .line 19
    .line 20
    iget-boolean p1, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mCallerHasSystemAccess:Z

    .line 21
    .line 22
    iget-boolean v3, v1, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mCallerHasSystemAccess:Z

    .line 23
    .line 24
    if-ne p1, v3, :cond_2a

    .line 25
    .line 26
    iget-object p1, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 27
    .line 28
    iget-object v3, v1, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 29
    .line 30
    invoke-static {p1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    if-eqz p1, :cond_2a

    .line 35
    .line 36
    iget-boolean p0, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mIsForEnterprise:Z

    .line 37
    .line 38
    iget-boolean p1, v1, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mIsForEnterprise:Z

    .line 39
    .line 40
    if-ne p0, p1, :cond_2a

    .line 41
    .line 42
    return v0

    .line 43
    :cond_2a
    return v2
.end method

.method public final hashCode()I
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iget-object v1, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 12
    .line 13
    iget-boolean v2, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mCallerHasSystemAccess:Z

    .line 14
    .line 15
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    iget-boolean p0, p0, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;->mIsForEnterprise:Z

    .line 20
    .line 21
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    return p0
.end method
