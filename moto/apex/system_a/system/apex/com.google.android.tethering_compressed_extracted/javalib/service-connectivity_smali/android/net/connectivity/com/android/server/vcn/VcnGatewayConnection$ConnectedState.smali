.class Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;
.super Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;
.source "VcnGatewayConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ConnectedState"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 3

    .line 2057
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V

    return-void
.end method

.method private getTransportMask(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)I
    .registers 6

    if-nez p1, :cond_5

    const/high16 p0, 0x10000000

    return p0

    .line 2215
    :cond_5
    iget-object p0, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object p0

    array-length p1, p0

    const/4 v0, 0x0

    move v1, v0

    :goto_e
    if-ge v0, p1, :cond_19

    aget v2, p0, v0

    const/4 v3, 0x1

    shl-int v2, v3, v2

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_19
    return v1
.end method

.method private handleDataStallSuspected(Landroid/net/Network;)V
    .registers 3

    .line 2222
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object v0

    .line 2224
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_38

    .line 2225
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const-string v0, "Perform Mobility update to recover from suspected data stall"

    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2226
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;->setNetwork(Landroid/net/Network;)V

    :cond_38
    return-void
.end method

.method private handleMigrationCompleted(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventMigrationCompletedInfo;)V
    .registers 15

    .line 2154
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Migration completed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v2

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2156
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmCurrentToken(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v2

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmTunnelIface(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager$IpSecTunnelInterface;

    move-result-object v3

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    iget-object v4, v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    iget-object v5, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventMigrationCompletedInfo;->inTransform:Landroid/net/IpSecTransform;

    const/4 v6, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->applyTransform(ILandroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/Network;Landroid/net/IpSecTransform;I)V

    .line 2163
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmCurrentToken(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v8

    iget-object p0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmTunnelIface(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager$IpSecTunnelInterface;

    move-result-object v9

    iget-object p0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p0

    iget-object v10, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    iget-object v11, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventMigrationCompletedInfo;->outTransform:Landroid/net/IpSecTransform;

    const/4 v12, 0x1

    move-object v7, v1

    invoke-virtual/range {v7 .. v12}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->applyTransform(ILandroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/Network;Landroid/net/IpSecTransform;I)V

    .line 2170
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmTunnelIface(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager$IpSecTunnelInterface;

    move-result-object p0

    iget-object p1, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p1

    iget-object v0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmChildConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    move-result-object v0

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeConnectionInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/ipsec/ike/IkeSessionConnectionInfo;

    move-result-object v2

    invoke-virtual {v1, p0, p1, v0, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->updateNetworkAgent(Landroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)V

    .line 2173
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmConnectivityManager(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/ConnectivityManager;

    move-result-object p0

    iget-object p1, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p1

    .line 2174
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object p1

    const/4 v0, 0x0

    .line 2173
    invoke-virtual {p0, p1, v0}, Landroid/net/ConnectivityManager;->reportNetworkConnectivity(Landroid/net/Network;Z)V

    return-void
.end method

.method private handleUnderlyingNetworkChanged(Landroid/os/Message;)V
    .registers 5

    .line 2178
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    .line 2179
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventUnderlyingNetworkChangedInfo;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventUnderlyingNetworkChangedInfo;->newUnderlying:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)V

    .line 2181
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p1

    if-nez p1, :cond_21

    .line 2182
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const-string p1, "Underlying network lost"

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    return-void

    :cond_21
    if-eqz v0, :cond_60

    .line 2191
    iget-object p1, v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v1

    iget-object v1, v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    invoke-virtual {p1, v1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_34

    goto :goto_60

    .line 2201
    :cond_34
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p1

    if-eqz p1, :cond_5f

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmChildConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    move-result-object p1

    if-eqz p1, :cond_5f

    .line 2203
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmTunnelIface(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager$IpSecTunnelInterface;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmChildConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeConnectionInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/ipsec/ike/IkeSessionConnectionInfo;

    move-result-object v2

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->updateNetworkAgent(Landroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)V

    :cond_5f
    return-void

    .line 2192
    :cond_60
    :goto_60
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Migrating to new network: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v2

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2193
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object p1

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v1

    .line 2194
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->getTransportMask(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)I

    move-result v0

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v2

    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->getTransportMask(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)I

    move-result v2

    .line 2193
    invoke-virtual {p1, v1, v0, v2}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logUnderlyingNetworkSwitched(III)V

    .line 2195
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;->setNetwork(Landroid/net/Network;)V

    return-void
.end method


# virtual methods
.method protected enterState()V
    .registers 5

    .line 2060
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmTunnelIface(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager$IpSecTunnelInterface;

    move-result-object v0

    if-nez v0, :cond_25

    .line 2064
    :try_start_8
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIpSecManager(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager;

    move-result-object v1

    sget-object v2, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->DUMMY_ADDR:Ljava/net/InetAddress;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v3

    iget-object v3, v3, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    .line 2065
    invoke-virtual {v1, v2, v2, v3}, Landroid/net/IpSecManager;->createIpSecTunnelInterface(Ljava/net/InetAddress;Ljava/net/InetAddress;Landroid/net/Network;)Landroid/net/IpSecManager$IpSecTunnelInterface;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmTunnelIface(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/IpSecManager$IpSecTunnelInterface;)V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_1f} :catch_20
    .catch Landroid/net/IpSecManager$ResourceUnavailableException; {:try_start_8 .. :try_end_1f} :catch_20

    return-void

    .line 2068
    :catch_20
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->teardownAsynchronously()V

    :cond_25
    return-void
.end method

.method protected exitState()V
    .registers 1

    .line 2252
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->setSafeModeAlarm()V

    return-void
.end method

.method protected processStateMsg(Landroid/os/Message;)V
    .registers 15

    .line 2075
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_ec

    .line 2148
    :pswitch_5
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->logUnhandledMessage(Landroid/os/Message;)V

    return-void

    .line 2143
    :pswitch_9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDataStallSuspectedInfo;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDataStallSuspectedInfo;->network:Landroid/net/Network;

    .line 2145
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->handleDataStallSuspected(Landroid/net/Network;)V

    return-void

    .line 2139
    :pswitch_13
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventIkeConnectionInfoChangedInfo;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventIkeConnectionInfoChangedInfo;->ikeConnectionInfo:Landroid/net/ipsec/ike/IkeSessionConnectionInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmIkeConnectionInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)V

    return-void

    .line 2133
    :pswitch_1f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventMigrationCompletedInfo;

    .line 2136
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->handleMigrationCompleted(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventMigrationCompletedInfo;)V

    return-void

    .line 2130
    :pswitch_27
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->handleSafeModeTimeoutExceeded()V

    return-void

    .line 2127
    :pswitch_2b
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->handleDisconnectRequested(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;)V

    return-void

    .line 2100
    :pswitch_33
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmChildConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    move-result-object v5

    .line 2101
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;->childSessionConfig:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmChildConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V

    .line 2103
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmCurrentToken(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v2

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmTunnelIface(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager$IpSecTunnelInterface;

    move-result-object v3

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmChildConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    move-result-object v4

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeConnectionInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/ipsec/ike/IkeSessionConnectionInfo;

    move-result-object v6

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->setupInterfaceAndNetworkAgent(ILandroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)V

    .line 2114
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;

    move-result-object p0

    iget-object p1, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-result-object p1

    iget-object v0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmSubscriptionGroup(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/os/ParcelUuid;

    move-result-object v0

    .line 2115
    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$Dependencies;->getParallelTunnelCount(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/os/ParcelUuid;)I

    move-result p0

    .line 2116
    iget-object p1, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Parallel tunnel count: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_8a
    const/4 v0, 0x1

    add-int/lit8 v2, p0, -0x1

    if-ge p1, v2, :cond_ac

    .line 2119
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object v2

    iget-object v3, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    .line 2120
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mbuildOpportunisticChildParams(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/ipsec/ike/ChildSessionParams;

    move-result-object v3

    new-instance v4, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;

    iget-object v5, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmCurrentToken(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v6

    invoke-direct {v4, v5, v6, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;IZ)V

    .line 2119
    invoke-virtual {v2, v3, v4}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;->openChildSession(Landroid/net/ipsec/ike/ChildSessionParams;Landroid/net/ipsec/ike/ChildSessionCallback;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_8a

    :cond_ac
    return-void

    :pswitch_ad
    move-object v1, p0

    .line 2089
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventTransformCreatedInfo;

    .line 2092
    iget-object p1, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmCurrentToken(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v8

    iget-object p1, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmTunnelIface(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/IpSecManager$IpSecTunnelInterface;

    move-result-object v9

    iget-object p1, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p1

    iget-object v10, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    iget-object v11, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventTransformCreatedInfo;->transform:Landroid/net/IpSecTransform;

    iget v12, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventTransformCreatedInfo;->direction:I

    move-object v7, v1

    invoke-virtual/range {v7 .. v12}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->applyTransform(ILandroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/Network;Landroid/net/IpSecTransform;I)V

    return-void

    :pswitch_cf
    move-object v1, p0

    .line 2082
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    .line 2083
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void

    :pswitch_dd
    move-object v1, p0

    .line 2086
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void

    :pswitch_e6
    move-object v1, p0

    .line 2077
    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->handleUnderlyingNetworkChanged(Landroid/os/Message;)V

    return-void

    nop

    :pswitch_data_ec
    .packed-switch 0x1
        :pswitch_e6
        :pswitch_5
        :pswitch_dd
        :pswitch_cf
        :pswitch_ad
        :pswitch_33
        :pswitch_2b
        :pswitch_5
        :pswitch_5
        :pswitch_27
        :pswitch_1f
        :pswitch_13
        :pswitch_9
    .end packed-switch
.end method

.method protected setupInterfaceAndNetworkAgent(ILandroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)V
    .registers 6

    .line 2236
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->setupInterface(ILandroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V

    .line 2238
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p1

    .line 2241
    iget-object p4, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    if-nez p1, :cond_15

    .line 2239
    invoke-virtual {p0, p2, p3, p5}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->buildNetworkAgent(Landroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p0

    invoke-static {p4, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;)V

    return-void

    .line 2241
    :cond_15
    invoke-static {p4}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object p1

    invoke-virtual {p0, p2, p1, p3, p5}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->updateNetworkAgent(Landroid/net/IpSecManager$IpSecTunnelInterface;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)V

    .line 2245
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedStateBase;->clearFailedAttemptCounterAndSafeModeAlarm()V

    return-void
.end method
