.class Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;
.super Ljava/lang/Object;
.source "IpSecService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RefcountedResourceArray"
.end annotation


# instance fields
.field mArray:Landroid/util/SparseArray;

.field private final mTypeName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 564
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 561
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->mArray:Landroid/util/SparseArray;

    .line 565
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->mTypeName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method getRefcountedResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;
    .registers 3

    .line 583
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->mArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    if-eqz v0, :cond_b

    return-object v0

    .line 585
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->mTypeName:Ljava/lang/String;

    .line 586
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "No such %s found for given id: %d"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;
    .registers 2

    .line 574
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getRefcountedResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->getResource()Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object p0

    return-object p0
.end method

.method put(ILandroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;)V
    .registers 4

    .line 593
    const-string v0, "Null resources cannot be added"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 594
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->mArray:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method remove(I)V
    .registers 2

    .line 598
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->mArray:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 603
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->mArray:Landroid/util/SparseArray;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
