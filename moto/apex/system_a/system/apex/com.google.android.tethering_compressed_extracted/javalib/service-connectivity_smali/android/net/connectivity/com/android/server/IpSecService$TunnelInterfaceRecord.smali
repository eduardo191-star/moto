.class final Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;
.super Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;
.source "IpSecService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "TunnelInterfaceRecord"
.end annotation


# instance fields
.field private final mIfId:I

.field private final mIkey:I

.field private final mInterfaceName:Ljava/lang/String;

.field private final mLocalAddress:Ljava/lang/String;

.field private final mOkey:I

.field private final mRemoteAddress:Ljava/lang/String;

.field private mUnderlyingNetwork:Landroid/net/Network;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/IpSecService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmInterfaceName(Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/IpSecService;ILjava/lang/String;Landroid/net/Network;Ljava/lang/String;Ljava/lang/String;III)V
    .registers 10

    .line 891
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    .line 892
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;I)V

    .line 894
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mInterfaceName:Ljava/lang/String;

    .line 895
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mUnderlyingNetwork:Landroid/net/Network;

    .line 896
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mLocalAddress:Ljava/lang/String;

    .line 897
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mRemoteAddress:Ljava/lang/String;

    .line 898
    iput p7, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIkey:I

    .line 899
    iput p8, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mOkey:I

    .line 900
    iput p9, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIfId:I

    return-void
.end method


# virtual methods
.method public freeUnderlyingResources()V
    .registers 11

    .line 910
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/IpSecService;->-$$Nest$fgetmNetd(Landroid/net/connectivity/com/android/server/IpSecService;)Landroid/net/connectivity/android/net/INetd;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mInterfaceName:Ljava/lang/String;

    invoke-interface {v0, v1}, Landroid/net/connectivity/android/net/INetd;->ipSecRemoveTunnelInterface(Ljava/lang/String;)V

    .line 912
    invoke-static {}, Landroid/net/connectivity/com/android/server/IpSecService;->-$$Nest$sfgetADDRESS_FAMILIES()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_6b

    aget v5, v0, v2

    .line 913
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/IpSecService;->-$$Nest$fgetmNetd(Landroid/net/connectivity/com/android/server/IpSecService;)Landroid/net/connectivity/android/net/INetd;

    move-result-object v3

    iget v4, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mUid:I

    iget v7, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mOkey:I

    iget v9, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIfId:I

    const/4 v6, 0x1

    const/4 v8, -0x1

    invoke-interface/range {v3 .. v9}, Landroid/net/connectivity/android/net/INetd;->ipSecDeleteSecurityPolicy(IIIIII)V

    .line 920
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/IpSecService;->-$$Nest$fgetmNetd(Landroid/net/connectivity/com/android/server/IpSecService;)Landroid/net/connectivity/android/net/INetd;

    move-result-object v3

    iget v4, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mUid:I

    iget v7, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIkey:I

    iget v9, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIfId:I

    const/4 v6, 0x0

    const/4 v8, -0x1

    invoke-interface/range {v3 .. v9}, Landroid/net/connectivity/android/net/INetd;->ipSecDeleteSecurityPolicy(IIIIII)V

    .line 927
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/IpSecService;->-$$Nest$fgetmNetd(Landroid/net/connectivity/com/android/server/IpSecService;)Landroid/net/connectivity/android/net/INetd;

    move-result-object v3

    iget v4, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mUid:I

    iget v7, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIkey:I

    iget v9, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIfId:I

    const/4 v6, 0x2

    const/4 v8, -0x1

    invoke-interface/range {v3 .. v9}, Landroid/net/connectivity/android/net/INetd;->ipSecDeleteSecurityPolicy(IIIIII)V
    :try_end_48
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_48} :catch_4b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_48} :catch_4b

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :catch_4b
    move-exception v0

    .line 936
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to delete VTI with interface name: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " and id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mResourceId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "IpSecService"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 944
    :cond_6b
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->getResourceTracker()Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->give()V

    .line 945
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    iget v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIkey:I

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService;->releaseNetId(I)V

    .line 946
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->this$0:Landroid/net/connectivity/com/android/server/IpSecService;

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mOkey:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/IpSecService;->releaseNetId(I)V

    return-void
.end method

.method public getIfId()I
    .registers 1

    .line 984
    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIfId:I

    return p0
.end method

.method public getIkey()I
    .registers 1

    .line 976
    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIkey:I

    return p0
.end method

.method public getInterfaceName()Ljava/lang/String;
    .registers 1

    .line 962
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method public getOkey()I
    .registers 1

    .line 980
    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mOkey:I

    return p0
.end method

.method protected getResourceTracker()Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;
    .registers 1

    .line 989
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->getUserRecord()Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    return-object p0
.end method

.method public getUnderlyingNetwork()Landroid/net/Network;
    .registers 1

    .line 958
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mUnderlyingNetwork:Landroid/net/Network;

    return-object p0
.end method

.method public invalidate()V
    .registers 2

    .line 994
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->getUserRecord()Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mResourceId:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->removeTunnelInterfaceRecord(I)V

    return-void
.end method

.method public setUnderlyingNetwork(Landroid/net/Network;)V
    .registers 2

    .line 953
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mUnderlyingNetwork:Landroid/net/Network;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 999
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{super="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1001
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mInterfaceName="

    .line 1002
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mInterfaceName:Ljava/lang/String;

    .line 1003
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mUnderlyingNetwork="

    .line 1004
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mUnderlyingNetwork:Landroid/net/Network;

    .line 1005
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mLocalAddress="

    .line 1006
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mLocalAddress:Ljava/lang/String;

    .line 1007
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mRemoteAddress="

    .line 1008
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mRemoteAddress:Ljava/lang/String;

    .line 1009
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIkey="

    .line 1010
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mIkey:I

    .line 1011
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mOkey="

    .line 1012
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->mOkey:I

    .line 1013
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    .line 1014
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1015
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
