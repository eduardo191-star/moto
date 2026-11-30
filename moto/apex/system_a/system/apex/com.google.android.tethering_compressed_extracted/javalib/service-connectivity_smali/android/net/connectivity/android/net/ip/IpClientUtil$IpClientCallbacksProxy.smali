.class Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;
.super Landroid/net/connectivity/android/net/ip/IIpClientCallbacks$Stub;
.source "IpClientUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/ip/IpClientUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IpClientCallbacksProxy"
.end annotation


# instance fields
.field protected final mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;


# direct methods
.method constructor <init>(Landroid/net/connectivity/android/net/ip/IpClientCallbacks;)V
    .registers 2

    .line 93
    invoke-direct {p0}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks$Stub;-><init>()V

    .line 94
    iput-object p1, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 214
    const-string p0, "2e60807fa23098f6369114c498c0ceaeaccfab70"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/16 p0, 0x18

    return p0
.end method

.method public installPacketFilter([B)V
    .registers 2

    .line 162
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->installPacketFilter([B)V

    return-void
.end method

.method public onIpClientCreated(Landroid/net/connectivity/android/net/ip/IIpClient;)V
    .registers 2

    .line 99
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onIpClientCreated(Landroid/net/connectivity/android/net/ip/IIpClient;)V

    return-void
.end method

.method public onLinkPropertiesChange(Landroid/net/LinkProperties;)V
    .registers 3

    .line 143
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    new-instance v0, Landroid/net/LinkProperties;

    invoke-direct {v0, p1}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onLinkPropertiesChange(Landroid/net/LinkProperties;)V

    return-void
.end method

.method public onNewDhcpResults(Landroid/net/connectivity/android/net/DhcpResultsParcelable;)V
    .registers 2

    .line 120
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onNewDhcpResults(Landroid/net/connectivity/android/net/DhcpResultsParcelable;)V

    return-void
.end method

.method public onPostDhcpAction()V
    .registers 1

    .line 109
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onPostDhcpAction()V

    return-void
.end method

.method public onPreDhcpAction()V
    .registers 1

    .line 104
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onPreDhcpAction()V

    return-void
.end method

.method public onPreconnectionStart(Ljava/util/List;)V
    .registers 2

    .line 191
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onPreconnectionStart(Ljava/util/List;)V

    return-void
.end method

.method public onProvisioningFailure(Landroid/net/LinkProperties;)V
    .registers 3

    .line 137
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    new-instance v0, Landroid/net/LinkProperties;

    invoke-direct {v0, p1}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onProvisioningFailure(Landroid/net/LinkProperties;)V

    return-void
.end method

.method public onProvisioningSuccess(Landroid/net/LinkProperties;)V
    .registers 3

    .line 133
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    new-instance v0, Landroid/net/LinkProperties;

    invoke-direct {v0, p1}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onProvisioningSuccess(Landroid/net/LinkProperties;)V

    return-void
.end method

.method public onQuit()V
    .registers 1

    .line 156
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onQuit()V

    return-void
.end method

.method public onReachabilityFailure(Landroid/net/connectivity/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;)V
    .registers 2

    .line 198
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onReachabilityFailure(Landroid/net/connectivity/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;)V

    return-void
.end method

.method public onReachabilityLost(Ljava/lang/String;)V
    .registers 2

    .line 150
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->onReachabilityLost(Ljava/lang/String;)V

    return-void
.end method

.method public setFallbackMulticastFilter(Z)V
    .registers 2

    .line 178
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->setFallbackMulticastFilter(Z)V

    return-void
.end method

.method public setMaxDtimMultiplier(I)V
    .registers 2

    .line 204
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->setMaxDtimMultiplier(I)V

    return-void
.end method

.method public setNeighborDiscoveryOffload(Z)V
    .registers 2

    .line 185
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->setNeighborDiscoveryOffload(Z)V

    return-void
.end method

.method public startReadPacketFilter()V
    .registers 1

    .line 171
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;->mCb:Landroid/net/connectivity/android/net/ip/IpClientCallbacks;

    invoke-virtual {p0}, Landroid/net/connectivity/android/net/ip/IpClientCallbacks;->startReadPacketFilter()V

    return-void
.end method
