.class final Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ThreadNetworkCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/thread/ThreadNetworkControllerService;


# direct methods
.method private constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 2

    .line 869
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadNetworkControllerService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .registers 4

    .line 872
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 873
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Thread network is available: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onLocalNetworkInfoChanged(Landroid/net/Network;Landroid/net/LocalNetworkInfo;)V
    .registers 6

    .line 886
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 887
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "LocalNetworkInfo of Thread network changed: {threadNetwork: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", localNetworkInfo: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 893
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-virtual {p2}, Landroid/net/LocalNetworkInfo;->getUpstreamNetwork()Landroid/net/Network;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fputmUpstreamNetwork(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/net/Network;)V

    .line 894
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmUpstreamNetwork(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/net/Network;

    move-result-object p1

    .line 898
    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    if-nez p1, :cond_46

    .line 895
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$smnewInfraLinkStateBuilder()Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$msetInfraLinkState(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/openthread/InfraLinkState;)V

    return-void

    .line 898
    :cond_46
    invoke-static {p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmNetworkToLinkProperties(Lcom/android/server/thread/ThreadNetworkControllerService;)Ljava/util/Map;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmUpstreamNetwork(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/net/Network;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_73

    .line 899
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmNetworkToLinkProperties(Lcom/android/server/thread/ThreadNetworkControllerService;)Ljava/util/Map;

    move-result-object p2

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmUpstreamNetwork(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/net/Network;

    move-result-object v0

    .line 900
    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/LinkProperties;

    invoke-static {p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$smnewInfraLinkStateBuilder(Landroid/net/LinkProperties;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object p2

    .line 901
    invoke-virtual {p2}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p2

    .line 899
    invoke-static {p1, p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$msetInfraLinkState(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/openthread/InfraLinkState;)V

    .line 903
    :cond_73
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmNsdPublisher(Lcom/android/server/thread/ThreadNetworkControllerService;)Lcom/android/server/thread/NsdPublisher;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmUpstreamNetwork(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/net/Network;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/thread/NsdPublisher;->setNetworkForHostResolution(Landroid/net/Network;)V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 5

    .line 878
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 879
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread network is lost: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 880
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$ThreadNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$smnewInfraLinkStateBuilder()Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$msetInfraLinkState(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/openthread/InfraLinkState;)V

    return-void
.end method
