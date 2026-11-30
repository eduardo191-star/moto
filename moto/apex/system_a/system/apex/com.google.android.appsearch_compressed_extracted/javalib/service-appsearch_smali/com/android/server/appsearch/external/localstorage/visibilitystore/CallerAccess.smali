.class public Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mCallingPackageName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public doesCallerHaveSelfAccess()Z
    .registers 1

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 1
    if-ne p0, p1, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_4
    instance-of v0, p1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;

    .line 6
    .line 7
    if-nez v0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return p0

    .line 11
    :cond_a
    check-cast p1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;

    .line 12
    .line 13
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 14
    .line 15
    iget-object p1, p1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method
