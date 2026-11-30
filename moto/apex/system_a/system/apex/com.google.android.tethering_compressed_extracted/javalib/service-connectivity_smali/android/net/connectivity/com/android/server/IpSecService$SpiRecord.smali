.class final Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;
.super Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;
.source "IpSecService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SpiRecord"
.end annotation


# instance fields
.field private final mDestinationAddress:Ljava/lang/String;

.field private mOwnedByTransform:Z

.field private final mSourceAddress:Ljava/lang/String;

.field private mSpi:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/IpSecService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/IpSecService;ILjava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 749
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    .line 750
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;I)V

    const/4 p1, 0x0

    .line 746
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mOwnedByTransform:Z

    .line 751
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mSourceAddress:Ljava/lang/String;

    .line 752
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mDestinationAddress:Ljava/lang/String;

    .line 753
    iput p5, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mSpi:I

    return-void
.end method


# virtual methods
.method public freeUnderlyingResources()V
    .registers 10

    .line 760
    :try_start_0
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mOwnedByTransform:Z

    if-nez v0, :cond_2f

    .line 761
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/IpSecService;->-$$Nest$fgetmNetd(Landroid/net/connectivity/com/android/server/IpSecService;)Landroid/net/connectivity/android/net/INetd;

    move-result-object v1

    iget v2, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mUid:I

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mSourceAddress:Ljava/lang/String;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mDestinationAddress:Ljava/lang/String;

    iget v5, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mSpi:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    invoke-interface/range {v1 .. v8}, Landroid/net/connectivity/android/net/INetd;->ipSecDeleteSecurityAssociation(ILjava/lang/String;Ljava/lang/String;IIII)V
    :try_end_18
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_18} :catch_19
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_18} :catch_19

    goto :goto_2f

    :catch_19
    move-exception v0

    .line 766
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to delete SPI reservation with ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mResourceId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "IpSecService"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2f
    :goto_2f
    const/4 v0, 0x0

    .line 769
    iput v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mSpi:I

    .line 771
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->getResourceTracker()Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->give()V

    return-void
.end method

.method public getDestinationAddress()Ljava/lang/String;
    .registers 1

    .line 779
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mDestinationAddress:Ljava/lang/String;

    return-object p0
.end method

.method public getOwnedByTransform()Z
    .registers 1

    .line 792
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mOwnedByTransform:Z

    return p0
.end method

.method protected getResourceTracker()Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;
    .registers 1

    .line 802
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->getUserRecord()Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    return-object p0
.end method

.method public getSpi()I
    .registers 1

    .line 775
    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mSpi:I

    return p0
.end method

.method public invalidate()V
    .registers 2

    .line 797
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->getUserRecord()Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mResourceId:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->removeSpiRecord(I)V

    return-void
.end method

.method public setOwnedByTransform()V
    .registers 2

    .line 783
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mOwnedByTransform:Z

    if-nez v0, :cond_8

    const/4 v0, 0x1

    .line 788
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mOwnedByTransform:Z

    return-void

    .line 785
    :cond_8
    const-string p0, "Cannot own an SPI twice!"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 807
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{super="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 810
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSpi="

    .line 811
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mSpi:I

    .line 812
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mSourceAddress="

    .line 813
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mSourceAddress:Ljava/lang/String;

    .line 814
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDestinationAddress="

    .line 815
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mDestinationAddress:Ljava/lang/String;

    .line 816
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mOwnedByTransform="

    .line 817
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->mOwnedByTransform:Z

    .line 818
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    .line 819
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 820
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
