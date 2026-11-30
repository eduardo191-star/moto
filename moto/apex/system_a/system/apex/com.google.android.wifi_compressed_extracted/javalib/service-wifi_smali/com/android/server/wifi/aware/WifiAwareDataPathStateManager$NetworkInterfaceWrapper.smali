.class public Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;
.super Ljava/lang/Object;
.source "WifiAwareDataPathStateManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;


# direct methods
.method public static synthetic $r8$lambda$uH8U-EFza143TQfrcTy-RyBD3-U(I)[Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;
    .registers 1

    .line 1784
    new-array p0, p0, [Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    return-object p0
.end method

.method public constructor <init>(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)V
    .registers 2

    .line 1750
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public configureAgentProperties(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Landroid/net/NetworkCapabilities$Builder;Landroid/net/LinkProperties;Ljava/net/NetworkInterface;)Z
    .registers 10

    const/4 p0, 0x0

    .line 1760
    const-string v0, "onDataPathConfirm: ACCEPT nnri="

    const-string v1, "WifiAwareDataPathStMgr"

    if-nez p4, :cond_1c

    .line 1761
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ": can\'t get network interface (null)"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    .line 1765
    :cond_1c
    invoke-virtual {p4}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object p4

    .line 1766
    :cond_20
    invoke-interface {p4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_38

    .line 1767
    invoke-interface {p4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InetAddress;

    .line 1768
    instance-of v4, v2, Ljava/net/Inet6Address;

    if-eqz v4, :cond_20

    invoke-virtual {v2}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v4

    if-eqz v4, :cond_20

    goto :goto_39

    :cond_38
    move-object v2, v3

    :goto_39
    if-nez v2, :cond_50

    .line 1775
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ": no link local addresses"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    .line 1779
    :cond_50
    iget p0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->uid:I

    invoke-virtual {p2, p0}, Landroid/net/NetworkCapabilities$Builder;->setRequestorUid(I)Landroid/net/NetworkCapabilities$Builder;

    .line 1780
    iget-object p0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->packageName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Landroid/net/NetworkCapabilities$Builder;->setRequestorPackageName(Ljava/lang/String;)Landroid/net/NetworkCapabilities$Builder;

    .line 1781
    new-instance p0, Landroid/net/wifi/aware/WifiAwareAgentNetworkSpecifier;

    iget-object p4, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->equivalentRequests:Ljava/util/Set;

    .line 1782
    invoke-interface {p4}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p4

    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation$$ExternalSyntheticLambda0;-><init>()V

    .line 1783
    invoke-interface {p4, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p4

    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper$$ExternalSyntheticLambda0;-><init>()V

    .line 1784
    invoke-interface {p4, v0}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p4

    check-cast p4, [Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    invoke-direct {p0, p4}, Landroid/net/wifi/aware/WifiAwareAgentNetworkSpecifier;-><init>([Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;)V

    .line 1781
    invoke-virtual {p2, p0}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    .line 1786
    iget-object p0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-virtual {p3, p0}, Landroid/net/LinkProperties;->setInterfaceName(Ljava/lang/String;)V

    .line 1787
    new-instance p0, Landroid/net/LinkAddress;

    const/16 p2, 0x40

    invoke-direct {p0, v2, p2}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {p3, p0}, Landroid/net/LinkProperties;->addLinkAddress(Landroid/net/LinkAddress;)Z

    .line 1788
    new-instance p0, Landroid/net/RouteInfo;

    new-instance p2, Landroid/net/IpPrefix;

    const-string p4, "fe80::/64"

    invoke-direct {p2, p4}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    const/4 p4, 0x1

    invoke-direct {p0, p2, v3, p1, p4}, Landroid/net/RouteInfo;-><init>(Landroid/net/IpPrefix;Ljava/net/InetAddress;Ljava/lang/String;I)V

    invoke-virtual {p3, p0}, Landroid/net/LinkProperties;->addRoute(Landroid/net/RouteInfo;)Z

    return p4
.end method

.method public isAddressUsable(Landroid/net/LinkProperties;)Z
    .registers 5

    .line 1800
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/LinkAddress;

    invoke-virtual {p1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p1

    .line 1803
    :try_start_f
    new-instance v1, Ljava/net/DatagramSocket;

    invoke-direct {v1, v0, p1}, Ljava/net/DatagramSocket;-><init>(ILjava/net/InetAddress;)V
    :try_end_14
    .catch Ljava/net/SocketException; {:try_start_f .. :try_end_14} :catch_19
    .catchall {:try_start_f .. :try_end_14} :catchall_1b

    .line 1811
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    const/4 p0, 0x1

    return p0

    :catch_19
    move-exception v1

    goto :goto_1d

    :catchall_1b
    move-exception p0

    .line 1813
    throw p0

    .line 1805
    :goto_1d
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;->this$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Z

    move-result p0

    if-eqz p0, :cond_40

    .line 1806
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t create socket on address "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " -- "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareDataPathStMgr"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_40
    return v0
.end method

.method public setConnected(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;)V
    .registers 2

    .line 1821
    invoke-virtual {p1}, Landroid/net/NetworkAgent;->markConnected()V

    return-void
.end method
