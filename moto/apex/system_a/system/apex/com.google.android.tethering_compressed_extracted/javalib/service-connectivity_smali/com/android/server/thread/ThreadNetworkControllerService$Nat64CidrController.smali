.class final Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;
.super Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest$Stub;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Nat64CidrController"
.end annotation


# instance fields
.field private mNat64Cidr:Landroid/net/LinkAddress;

.field final synthetic this$0:Lcom/android/server/thread/ThreadNetworkControllerService;


# direct methods
.method public static synthetic $r8$lambda$H5wTXg-IvH48k7e2XxRR8gDNwdQ(Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;Landroid/net/IpPrefix;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->lambda$onIpv4PrefixConflict$0(Landroid/net/IpPrefix;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UVnrHLJDyFelf7onjJGEUjt6okM(Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->lambda$maybeRequestNat64Cidr$1()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmNat64Cidr(Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;)Landroid/net/LinkAddress;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->mNat64Cidr:Landroid/net/LinkAddress;

    return-object p0
.end method

.method private constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 2

    .line 2151
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadNetworkControllerService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    return-void
.end method

.method private synthetic lambda$maybeRequestNat64Cidr$1()V
    .registers 1

    .line 2195
    invoke-virtual {p0}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->maybeUpdateNat64Cidr()V

    return-void
.end method

.method private synthetic lambda$onIpv4PrefixConflict$0(Landroid/net/IpPrefix;)V
    .registers 2

    .line 2158
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->onIpv4PrefixConflictInternal(Landroid/net/IpPrefix;)V

    return-void
.end method

.method private maybeReleaseNat64Cidr()V
    .registers 4

    .line 2202
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->mNat64Cidr:Landroid/net/LinkAddress;

    if-nez v0, :cond_5

    return-void

    .line 2205
    :cond_5
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Released NAT64 CIDR: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->mNat64Cidr:Landroid/net/LinkAddress;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2206
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->mNat64Cidr:Landroid/net/LinkAddress;

    .line 2207
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmRoutingCoordinatorManager(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;->releaseDownstream(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V

    return-void
.end method

.method private maybeRequestNat64Cidr()V
    .registers 6

    .line 2189
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->mNat64Cidr:Landroid/net/LinkAddress;

    if-eqz v0, :cond_5

    return-void

    .line 2192
    :cond_5
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmRoutingCoordinatorManager(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;

    move-result-object v0

    .line 2193
    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;->requestDownstreamAddress(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object v0

    if-nez v0, :cond_22

    .line 2195
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmHandler(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;)V

    const-wide/32 v3, 0x927c0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2197
    :cond_22
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->mNat64Cidr:Landroid/net/LinkAddress;

    .line 2198
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Allocated NAT64 CIDR: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->mNat64Cidr:Landroid/net/LinkAddress;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method private onIpv4PrefixConflictInternal(Landroid/net/IpPrefix;)V
    .registers 5

    .line 2162
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 2164
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Conflict on NAT64 CIDR: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 2165
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->maybeReleaseNat64Cidr()V

    .line 2166
    invoke-virtual {p0}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->maybeUpdateNat64Cidr()V

    return-void
.end method


# virtual methods
.method public maybeUpdateNat64Cidr()V
    .registers 5

    .line 2170
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 2172
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmPersistentSettings(Lcom/android/server/thread/ThreadNetworkControllerService;)Lcom/android/server/thread/ThreadPersistentSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/thread/ThreadPersistentSettings;->getConfiguration()Landroid/net/thread/ThreadConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/thread/ThreadConfiguration;->isNat64Enabled()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 2173
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->maybeRequestNat64Cidr()V

    goto :goto_1c

    .line 2175
    :cond_19
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->maybeReleaseNat64Cidr()V

    .line 2178
    :goto_1c
    :try_start_1c
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mgetOtDaemon(Lcom/android/server/thread/ThreadNetworkControllerService;)Lcom/android/server/thread/openthread/IOtDaemon;

    move-result-object v0

    .line 2180
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->mNat64Cidr:Landroid/net/LinkAddress;

    if-nez v1, :cond_28

    const/4 v1, 0x0

    goto :goto_2c

    :cond_28
    invoke-virtual {v1}, Landroid/net/LinkAddress;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2c
    new-instance v2, Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;

    const-string v3, "setNat64Cidr"

    invoke-direct {v2, v3}, Lcom/android/server/thread/ThreadNetworkControllerService$LoggingOtStatusReceiver;-><init>(Ljava/lang/String;)V

    .line 2179
    invoke-interface {v0, v1, v2}, Lcom/android/server/thread/openthread/IOtDaemon;->setNat64Cidr(Ljava/lang/String;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_36} :catch_37
    .catch Landroid/net/thread/ThreadNetworkException; {:try_start_1c .. :try_end_36} :catch_37

    goto :goto_41

    :catch_37
    move-exception v0

    .line 2183
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v1

    const-string v2, "Failed to set NAT64 CIDR at otd-daemon"

    invoke-virtual {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2185
    :goto_41
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mmaybeSendLinkProperties(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    return-void
.end method

.method public onIpv4PrefixConflict(Landroid/net/IpPrefix;)V
    .registers 4

    .line 2158
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmHandler(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService$Nat64CidrController;Landroid/net/IpPrefix;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
