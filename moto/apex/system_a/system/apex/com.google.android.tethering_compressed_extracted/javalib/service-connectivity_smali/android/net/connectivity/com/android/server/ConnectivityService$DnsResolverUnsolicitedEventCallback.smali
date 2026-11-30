.class Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;
.super Landroid/net/connectivity/android/net/resolv/aidl/IDnsResolverUnsolicitedEventListener$Stub;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DnsResolverUnsolicitedEventCallback"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method public static synthetic $r8$lambda$pdhrbFEPKYqVFL-etc9X6Cjhe6g(Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;->lambda$onNat64PrefixEvent$0(Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V
    .registers 2

    .line 3735
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/resolv/aidl/IDnsResolverUnsolicitedEventListener$Stub;-><init>()V

    return-void
.end method

.method private synthetic lambda$onNat64PrefixEvent$0(Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;)V
    .registers 5

    .line 3767
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v0, p1, Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;->netId:I

    iget v1, p1, Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;->prefixOperation:I

    iget-object v2, p1, Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;->prefixAddress:Ljava/lang/String;

    iget p1, p1, Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;->prefixLength:I

    invoke-static {p0, v0, v1, v2, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleNat64PrefixEvent(Landroid/net/connectivity/com/android/server/ConnectivityService;IILjava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 3778
    const-string p0, "a2d92aab649c699b4fd87d5821b7f40b536ccdd9"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/16 p0, 0x11

    return p0
.end method

.method public onDnsHealthEvent(Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;)V
    .registers 4

    .line 3752
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p1, Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;->netId:I

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetNetworkAgentInfoForNetId(Landroid/net/connectivity/com/android/server/ConnectivityService;I)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 3760
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService;->mDefaultRequest:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mRequests:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/NetworkRequest;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->satisfies(Landroid/net/NetworkRequest;)Z

    move-result p0

    if-eqz p0, :cond_26

    .line 3761
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkMonitor()Landroid/net/connectivity/android/net/NetworkMonitorManager;

    move-result-object p0

    iget p1, p1, Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;->healthResult:I

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/NetworkMonitorManager;->notifyDnsResponse(I)Z

    :cond_26
    return-void
.end method

.method public onNat64PrefixEvent(Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;)V
    .registers 4

    .line 3767
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;Landroid/net/connectivity/android/net/resolv/aidl/Nat64PrefixEventParcel;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onPrivateDnsValidationEvent(Landroid/net/connectivity/android/net/resolv/aidl/PrivateDnsValidationEventParcel;)V
    .registers 7

    .line 3740
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$DnsResolverUnsolicitedEventCallback;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object p0

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;

    iget v2, p1, Landroid/net/connectivity/android/net/resolv/aidl/PrivateDnsValidationEventParcel;->netId:I

    iget-object v3, p1, Landroid/net/connectivity/android/net/resolv/aidl/PrivateDnsValidationEventParcel;->ipAddress:Ljava/lang/String;

    .line 3743
    invoke-static {v3}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    iget-object v4, p1, Landroid/net/connectivity/android/net/resolv/aidl/PrivateDnsValidationEventParcel;->hostname:Ljava/lang/String;

    iget p1, p1, Landroid/net/connectivity/android/net/resolv/aidl/PrivateDnsValidationEventParcel;->validation:I

    invoke-direct {v1, v2, v3, v4, p1}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;-><init>(ILjava/net/InetAddress;Ljava/lang/String;I)V

    const/16 p1, 0x26

    .line 3740
    invoke-virtual {p0, p1, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_26
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_26} :catch_27

    return-void

    .line 3746
    :catch_27
    const-string p0, "Error parsing ip address in validation event"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smloge(Ljava/lang/String;)V

    return-void
.end method
