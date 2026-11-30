.class public Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;
.super Ljava/lang/Object;
.source "EthernetNetworkFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getNetworkInterfaceByName(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;
    .registers 2

    .line 105
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;->getByName(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;

    move-result-object p0

    return-object p0
.end method

.method public getTcpBufferSizesFromResource(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 109
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    .line 110
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f0e0024

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public makeEthernetNetworkAgent(Landroid/content/Context;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;
    .registers 7

    .line 101
    new-instance p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;

    invoke-direct/range {p0 .. p6}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;-><init>(Landroid/content/Context;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;)V

    return-object p0
.end method

.method public makeIpClient(Landroid/content/Context;Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IpClientCallbacks;)V
    .registers 4

    .line 91
    invoke-static {p1, p2, p3}, Landroid/net/connectivity/android/net/ip/IpClientUtil;->makeIpClient(Landroid/content/Context;Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IpClientCallbacks;)V

    return-void
.end method

.method public makeIpClientManager(Landroid/net/connectivity/android/net/ip/IIpClient;)Landroid/net/connectivity/android/net/ip/IpClientManager;
    .registers 3

    .line 95
    new-instance p0, Landroid/net/connectivity/android/net/ip/IpClientManager;

    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/android/net/ip/IpClientManager;-><init>(Landroid/net/connectivity/android/net/ip/IIpClient;Ljava/lang/String;)V

    return-object p0
.end method
