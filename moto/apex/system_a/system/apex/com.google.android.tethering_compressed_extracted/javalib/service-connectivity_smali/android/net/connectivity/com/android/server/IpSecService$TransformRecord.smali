.class final Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;
.super Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;
.source "IpSecService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TransformRecord"
.end annotation


# instance fields
.field private final mConfig:Landroid/net/IpSecConfig;

.field private mNewDestinationAddress:Ljava/lang/String;

.field private mNewSourceAddress:Ljava/lang/String;

.field private final mSocket:Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;

.field private final mSpi:Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/IpSecService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/IpSecService;ILandroid/net/IpSecConfig;Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;)V
    .registers 6

    .line 623
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    .line 624
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;I)V

    const/4 p1, 0x0

    .line 619
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewSourceAddress:Ljava/lang/String;

    .line 620
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewDestinationAddress:Ljava/lang/String;

    .line 625
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    .line 626
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mSpi:Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    .line 627
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mSocket:Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;

    .line 629
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->setOwnedByTransform()V

    return-void
.end method

.method private verifyTunnelModeOrThrow()V
    .registers 2

    .line 655
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    invoke-virtual {p0}, Landroid/net/IpSecConfig;->getMode()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_a

    return-void

    .line 656
    :cond_a
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Migration requested/called on non-tunnel-mode transform"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public finishMigration()V
    .registers 3

    .line 674
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->verifyTunnelModeOrThrow()V

    .line 675
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewSourceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/IpSecConfig;->setSourceAddress(Ljava/lang/String;)V

    .line 676
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewDestinationAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/IpSecConfig;->setDestinationAddress(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 677
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewSourceAddress:Ljava/lang/String;

    .line 678
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewDestinationAddress:Ljava/lang/String;

    return-void
.end method

.method public freeUnderlyingResources()V
    .registers 10

    .line 692
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mSpi:Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->getSpi()I

    move-result v5

    .line 694
    :try_start_6
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/IpSecService;->-$$Nest$fgetmNetd(Landroid/net/connectivity/com/android/server/IpSecService;)Landroid/net/connectivity/android/net/INetd;

    move-result-object v1

    iget v2, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mUid:I

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    .line 696
    invoke-virtual {v0}, Landroid/net/IpSecConfig;->getSourceAddress()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    .line 697
    invoke-virtual {v0}, Landroid/net/IpSecConfig;->getDestinationAddress()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    .line 699
    invoke-virtual {v0}, Landroid/net/IpSecConfig;->getMarkValue()I

    move-result v6

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    .line 700
    invoke-virtual {v0}, Landroid/net/IpSecConfig;->getMarkMask()I

    move-result v7

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    .line 701
    invoke-virtual {v0}, Landroid/net/IpSecConfig;->getXfrmInterfaceId()I

    move-result v8

    .line 694
    invoke-interface/range {v1 .. v8}, Landroid/net/connectivity/android/net/INetd;->ipSecDeleteSecurityAssociation(ILjava/lang/String;Ljava/lang/String;IIII)V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_2f} :catch_30
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_2f} :catch_30

    goto :goto_46

    :catch_30
    move-exception v0

    .line 703
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to delete SA with ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mResourceId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "IpSecService"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 706
    :goto_46
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getResourceTracker()Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->give()V

    return-void
.end method

.method public getConfig()Landroid/net/IpSecConfig;
    .registers 1

    .line 633
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    return-object p0
.end method

.method public getNewDestinationAddress()Ljava/lang/String;
    .registers 1

    .line 651
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewDestinationAddress:Ljava/lang/String;

    return-object p0
.end method

.method public getNewSourceAddress()Ljava/lang/String;
    .registers 1

    .line 646
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewSourceAddress:Ljava/lang/String;

    return-object p0
.end method

.method protected getResourceTracker()Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;
    .registers 1

    .line 716
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->getUserRecord()Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    return-object p0
.end method

.method public getSpiRecord()Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;
    .registers 1

    .line 637
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mSpi:Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    return-object p0
.end method

.method public invalidate()V
    .registers 2

    .line 711
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->getUserRecord()Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mResourceId:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->removeTransformRecord(I)V

    return-void
.end method

.method public isMigrating()Z
    .registers 1

    .line 684
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->verifyTunnelModeOrThrow()V

    .line 686
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewSourceAddress:Ljava/lang/String;

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public startMigration(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 664
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->verifyTunnelModeOrThrow()V

    .line 665
    const-string v0, "newSourceAddress was null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 666
    const-string v0, "newDestinationAddress was null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 667
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewSourceAddress:Ljava/lang/String;

    .line 668
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mNewDestinationAddress:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 721
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{super="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 724
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSocket="

    .line 725
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mSocket:Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;

    .line 726
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSpi.mResourceId="

    .line 727
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mSpi:Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    iget v1, v1, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mResourceId:I

    .line 728
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mConfig="

    .line 729
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->mConfig:Landroid/net/IpSecConfig;

    .line 730
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    .line 731
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 732
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
