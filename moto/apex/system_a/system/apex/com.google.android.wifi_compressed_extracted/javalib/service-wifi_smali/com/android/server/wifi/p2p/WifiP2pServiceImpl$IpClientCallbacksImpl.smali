.class Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;
.super Lcom/android/wifi/x/android/net/ip/IpClientCallbacks;
.source "WifiP2pServiceImpl.java"


# instance fields
.field private final mGroupClientIpProvisioningMode:I

.field private final mHandler:Landroid/os/Handler;

.field private mP2pClientEapolIpInfo:Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;

.field private final mStartIndex:I

.field final synthetic this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$HRNw_2OF5uF8xr6zLUb0gF6xIRw(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;Lcom/android/wifi/x/android/net/ip/IIpClient;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->lambda$onIpClientCreated$0(Lcom/android/wifi/x/android/net/ip/IIpClient;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;ILandroid/os/Handler;ILandroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;)V
    .registers 6

    .line 921
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/net/ip/IpClientCallbacks;-><init>()V

    .line 922
    iput p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->mStartIndex:I

    .line 923
    iput-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->mHandler:Landroid/os/Handler;

    .line 924
    iput p4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->mGroupClientIpProvisioningMode:I

    .line 925
    iput-object p5, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->mP2pClientEapolIpInfo:Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;ILandroid/os/Handler;ILandroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;ILandroid/os/Handler;ILandroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;)V

    return-void
.end method

.method private synthetic lambda$onIpClientCreated$0(Lcom/android/wifi/x/android/net/ip/IIpClient;)V
    .registers 4

    .line 931
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmIpClientStartIndex(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)I

    move-result v0

    iget v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->mStartIndex:I

    if-eq v0, v1, :cond_b

    return-void

    .line 935
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fputmIpClient(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Lcom/android/wifi/x/android/net/ip/IIpClient;)V

    .line 938
    iget p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->mGroupClientIpProvisioningMode:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_59

    .line 950
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->mP2pClientEapolIpInfo:Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;

    if-eqz p1, :cond_37

    .line 952
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    .line 953
    invoke-static {v0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$mmakeStaticIpConfigurationFromEapolIpAddressInfo(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;)Landroid/net/StaticIpConfiguration;

    move-result-object p1

    if-eqz p1, :cond_37

    .line 956
    new-instance v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;-><init>()V

    .line 957
    invoke-virtual {v0}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withoutIpReachabilityMonitor()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object v0

    .line 958
    invoke-virtual {v0}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withRandomMacAddress()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object v0

    .line 959
    invoke-virtual {v0, p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withStaticConfiguration(Landroid/net/StaticIpConfiguration;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->build()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    move-result-object p1

    goto :goto_38

    :cond_37
    const/4 p1, 0x0

    :goto_38
    if-nez p1, :cond_72

    .line 964
    new-instance p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    invoke-direct {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;-><init>()V

    .line 965
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withoutIpReachabilityMonitor()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    .line 966
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withRandomMacAddress()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    const/16 v0, 0x7530

    .line 967
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withPreDhcpAction(I)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    const v0, 0x8ca0

    .line 968
    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withProvisioningTimeoutMs(I)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    .line 969
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->build()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    move-result-object p1

    goto :goto_72

    .line 940
    :cond_59
    new-instance p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    invoke-direct {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;-><init>()V

    .line 941
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withoutIPv4()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    .line 942
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withIpv6LinkLocalOnly()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    .line 943
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withRandomMacAddress()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    .line 944
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->withUniqueEui64AddressesOnly()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    .line 945
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->build()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    move-result-object p1

    .line 974
    :cond_72
    :goto_72
    :try_start_72
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/wifi/x/android/net/ip/IIpClient;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->toStableParcelable()Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/net/ip/IIpClient;->startProvisioning(Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;)V
    :try_end_7f
    .catch Landroid/os/RemoteException; {:try_start_72 .. :try_end_7f} :catch_80

    return-void

    :catch_80
    move-exception p0

    .line 976
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    return-void
.end method


# virtual methods
.method public onIpClientCreated(Lcom/android/wifi/x/android/net/ip/IIpClient;)V
    .registers 4

    .line 930
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;Lcom/android/wifi/x/android/net/ip/IIpClient;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onNewDhcpResults(Lcom/android/wifi/x/android/net/DhcpResultsParcelable;)V
    .registers 3

    .line 991
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p0

    const v0, 0x23020

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public onPostDhcpAction()V
    .registers 2

    .line 987
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p0

    const v0, 0x2301f

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public onPreDhcpAction()V
    .registers 2

    .line 983
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p0

    const v0, 0x2301e

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public onProvisioningFailure(Landroid/net/LinkProperties;)V
    .registers 2

    .line 999
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p0

    const p1, 0x23022

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public onProvisioningSuccess(Landroid/net/LinkProperties;)V
    .registers 3

    .line 995
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p0

    const v0, 0x23021

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method
