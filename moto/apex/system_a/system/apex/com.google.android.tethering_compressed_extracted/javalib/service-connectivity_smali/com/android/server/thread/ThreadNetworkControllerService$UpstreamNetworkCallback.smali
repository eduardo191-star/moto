.class final Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "UpstreamNetworkCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/thread/ThreadNetworkControllerService;


# direct methods
.method private constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 2

    .line 835
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadNetworkControllerService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;-><init>(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .registers 4

    .line 838
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 839
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Upstream network available: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method public onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .registers 7

    .line 853
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 855
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmNetworkToLinkProperties(Lcom/android/server/thread/ThreadNetworkControllerService;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkProperties;

    .line 856
    invoke-static {v0, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_57

    .line 859
    :cond_18
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Upstream network changed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 860
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmNetworkToLinkProperties(Lcom/android/server/thread/ThreadNetworkControllerService;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 863
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$fgetmUpstreamNetwork(Lcom/android/server/thread/ThreadNetworkControllerService;)Landroid/net/Network;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_57

    .line 864
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p2}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$smnewInfraLinkStateBuilder(Landroid/net/LinkProperties;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->build()Lcom/android/server/thread/openthread/InfraLinkState;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$msetInfraLinkState(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/openthread/InfraLinkState;)V

    :cond_57
    :goto_57
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 4

    .line 844
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$UpstreamNetworkCallback;->this$0:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/ThreadNetworkControllerService;)V

    .line 845
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Upstream network lost: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void
.end method
