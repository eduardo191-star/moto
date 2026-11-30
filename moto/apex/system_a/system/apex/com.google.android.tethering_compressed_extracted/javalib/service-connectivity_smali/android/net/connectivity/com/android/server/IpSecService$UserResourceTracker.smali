.class final Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;
.super Ljava/lang/Object;
.source "IpSecService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UserResourceTracker"
.end annotation


# instance fields
.field private final mUserRecords:Landroid/util/SparseArray;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 470
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 471
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->mUserRecords:Landroid/util/SparseArray;

    return-void
.end method

.method private checkCallerUid(I)V
    .registers 2

    .line 487
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    if-eq p1, p0, :cond_14

    const/16 p0, 0x3e8

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    if-ne p0, p1, :cond_f

    goto :goto_14

    .line 488
    :cond_f
    const-string p0, "Attempted access of unowned resources"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :cond_14
    :goto_14
    return-void
.end method


# virtual methods
.method public getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;
    .registers 3

    .line 475
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->checkCallerUid(I)V

    .line 477
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    if-nez v0, :cond_17

    .line 479
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;-><init>()V

    .line 480
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_17
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 494
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->mUserRecords:Landroid/util/SparseArray;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
