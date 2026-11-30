.class final Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;
.super Ljava/lang/Object;
.source "IpSecService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UserRecord"
.end annotation


# instance fields
.field final mEncapSocketRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

.field final mSocketQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

.field final mSpiQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

.field final mSpiRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

.field final mTransformQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

.field final mTransformRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

.field final mTunnelInterfaceRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

.field final mTunnelQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 382
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 402
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    const-class v1, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    .line 403
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 404
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    const-class v1, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;

    .line 405
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 406
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    const-class v1, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;

    .line 407
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mEncapSocketRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 408
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    const-class v1, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;

    .line 409
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelInterfaceRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 420
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    .line 421
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    .line 422
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSocketQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    .line 423
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    return-void
.end method


# virtual methods
.method removeEncapSocketRecord(I)V
    .registers 2

    .line 438
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mEncapSocketRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->remove(I)V

    return-void
.end method

.method removeSpiRecord(I)V
    .registers 2

    .line 426
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->remove(I)V

    return-void
.end method

.method removeTransformRecord(I)V
    .registers 2

    .line 430
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->remove(I)V

    return-void
.end method

.method removeTunnelInterfaceRecord(I)V
    .registers 2

    .line 434
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelInterfaceRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->remove(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{mSpiQuotaTracker="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 444
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    .line 445
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mTransformQuotaTracker="

    .line 446
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    .line 447
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSocketQuotaTracker="

    .line 448
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSocketQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    .line 449
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mTunnelQuotaTracker="

    .line 450
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    .line 451
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSpiRecords="

    .line 452
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 453
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mTransformRecords="

    .line 454
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 455
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mEncapSocketRecords="

    .line 456
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mEncapSocketRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 457
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mTunnelInterfaceRecords="

    .line 458
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelInterfaceRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 459
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    .line 460
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 461
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
