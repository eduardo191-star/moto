.class public abstract Landroid/net/connectivity/android/net/ip/IpClientCallbacks;
.super Ljava/lang/Object;
.source "IpClientCallbacks.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public installPacketFilter([B)V
    .registers 2

    .line 0
    return-void
.end method

.method public abstract onIpClientCreated(Landroid/net/connectivity/android/net/ip/IIpClient;)V
.end method

.method public onLinkPropertiesChange(Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onNewDhcpResults(Landroid/net/connectivity/android/net/DhcpResultsParcelable;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onPostDhcpAction()V
    .registers 1

    .line 0
    return-void
.end method

.method public onPreDhcpAction()V
    .registers 1

    .line 0
    return-void
.end method

.method public onPreconnectionStart(Ljava/util/List;)V
    .registers 2

    .line 0
    return-void
.end method

.method public abstract onProvisioningFailure(Landroid/net/LinkProperties;)V
.end method

.method public abstract onProvisioningSuccess(Landroid/net/LinkProperties;)V
.end method

.method public onQuit()V
    .registers 1

    .line 0
    return-void
.end method

.method public onReachabilityFailure(Landroid/net/connectivity/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;)V
    .registers 2

    .line 147
    iget-object p1, p1, Landroid/net/connectivity/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;->message:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onReachabilityLost(Ljava/lang/String;)V

    return-void
.end method

.method public onReachabilityLost(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public setFallbackMulticastFilter(Z)V
    .registers 2

    .line 0
    return-void
.end method

.method public setMaxDtimMultiplier(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public setNeighborDiscoveryOffload(Z)V
    .registers 2

    .line 0
    return-void
.end method

.method public startReadPacketFilter()V
    .registers 1

    .line 0
    return-void
.end method
