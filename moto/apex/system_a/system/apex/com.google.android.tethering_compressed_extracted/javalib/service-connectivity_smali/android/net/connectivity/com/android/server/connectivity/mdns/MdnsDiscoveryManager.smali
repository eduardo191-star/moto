.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;
.super Ljava/lang/Object;
.source "MdnsDiscoveryManager.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;
    }
.end annotation


# static fields
.field public static final DBG:Z


# instance fields
.field private final discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

.field private final executorProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;

.field private final mdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private final offloadCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

.field private final perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

.field private serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

.field private final sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;


# direct methods
.method public static synthetic $r8$lambda$I4UTGb6AelW_BrkvPxpBm8j4Zak(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->lambda$onResponseReceived$3(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Oogc5aVt1Fo656hquszKPH3ocHk(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->lambda$onFailedToParseMdnsResponse$4(IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Q6hooGxN2m7zn8kkP2QM1Mxgj8g(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Ljava/io/PrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->lambda$dump$5(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_6Dv4YBP3ng91gjoeV5nJuEC8MY(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->lambda$unregisterListener$1(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$q-gEu1CcyuetEbNjpthD879yUFg(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->lambda$handleUnregisterListener$2(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r0e3gb_pykihRTuzmj2rCVizzbk(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->lambda$registerListener$0(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetdiscoveryExecutor(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetexecutorProvider(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->executorProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmdnsFeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->mdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetperSocketServiceTypeClients(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleRemoveCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->handleRemoveCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartServiceSearchIfApplicable(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Z)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->startServiceSearchIfApplicable(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 48
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    .line 49
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->DBG:Z

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;)V
    .registers 6

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->executorProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;

    .line 157
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    .line 158
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 159
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    const/4 p3, 0x0

    invoke-direct {p1, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager-IA;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    .line 160
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->mdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    .line 161
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    invoke-interface {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2, p4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    .line 162
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->offloadCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    return-void
.end method

.method private getMdnsServiceTypeClient(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;
    .registers 3

    .line 419
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->supportsRequestingSpecificNetworks()Z

    move-result v0

    .line 422
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    if-eqz v0, :cond_f

    .line 420
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->getBySocketKey(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 422
    :cond_f
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->getAllMdnsServiceTypeClient()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private getMdnsServiceTypeClientByInterfaceName(Ljava/lang/String;)Ljava/util/List;
    .registers 3

    .line 480
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->supportsRequestingSpecificNetworks()Z

    move-result v0

    .line 483
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    if-eqz v0, :cond_f

    .line 481
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->getByInterfaceName(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 483
    :cond_f
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->getAllMdnsServiceTypeClient()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private handleOnFailedToParseMdnsResponse(IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 4

    .line 435
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->getMdnsServiceTypeClient(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    .line 436
    invoke-virtual {p3, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->onFailedToParseMdnsResponse(II)V

    goto :goto_8

    :cond_18
    return-void
.end method

.method private handleOnResponseReceived(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 4

    .line 413
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->getMdnsServiceTypeClient(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    .line 414
    invoke-virtual {v0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->processResponse(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    goto :goto_8

    :cond_18
    return-void
.end method

.method private handleRegisterListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V
    .registers 7

    .line 195
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 198
    :try_start_8
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->startDiscovery()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_d} :catch_e

    goto :goto_17

    :catch_e
    move-exception p1

    .line 200
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p2, "Failed to start discover."

    invoke-virtual {p0, p2, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 211
    :cond_17
    :goto_17
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getNetwork()Landroid/net/Network;

    move-result-object v1

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;

    invoke-direct {v2, p0, p3, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V

    invoke-interface {v0, p2, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->notifyNetworkRequested(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;)V

    return-void
.end method

.method private handleRemoveCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V
    .registers 5

    .line 443
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->getMdnsServiceTypeClient(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    .line 444
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getCacheKey()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    return-void

    .line 449
    :cond_21
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Remove cached services for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 451
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->getServiceCache()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->removeServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V

    return-void
.end method

.method private handleUnregisterListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V
    .registers 9

    .line 324
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    invoke-interface {v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->notifyNetworkUnrequested(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V

    .line 326
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    .line 327
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->getByServiceType(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 328
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_66

    :cond_12
    const/4 v0, 0x0

    .line 331
    :goto_13
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_52

    .line 332
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    .line 333
    invoke-virtual {v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->stopSendAndReceive(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 336
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->executorProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;->shutdownExecutorService(Ljava/util/concurrent/ScheduledExecutorService;)V

    .line 337
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    invoke-virtual {v2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->remove(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)V

    .line 368
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->mdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isCachedServicesRemovalEnabled()Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 369
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getCacheKey()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    move-result-object v1

    .line 370
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->mdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    .line 372
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->getCachedServicesRetentionTime()J

    move-result-wide v4

    .line 370
    invoke-virtual {v2, v3, v4, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->executeDelayed(Ljava/lang/Runnable;J)V

    :cond_4f
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 376
    :cond_52
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_66

    .line 378
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p2, "All service type listeners unregistered; stopping discovery"

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 379
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->stopDiscovery()V

    :cond_66
    :goto_66
    return-void
.end method

.method private synthetic lambda$dump$5(Ljava/io/PrintWriter;)V
    .registers 4

    .line 527
    const-string v0, "Clients:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 530
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->getAllMdnsServiceTypeClient()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    .line 531
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->dump(Ljava/io/PrintWriter;)V

    goto :goto_f

    .line 533
    :cond_1f
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 535
    const-string v0, "Cached services:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 536
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    if-eqz p0, :cond_30

    .line 537
    const-string v0, "  "

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    :cond_30
    return-void
.end method

.method private synthetic lambda$handleUnregisterListener$2(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V
    .registers 2

    .line 371
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->handleRemoveCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V

    return-void
.end method

.method private synthetic lambda$onFailedToParseMdnsResponse$4(IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 4

    .line 430
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->handleOnFailedToParseMdnsResponse(IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void
.end method

.method private synthetic lambda$onResponseReceived$3(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 3

    .line 386
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->handleOnResponseReceived(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void
.end method

.method private synthetic lambda$registerListener$0(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V
    .registers 4

    .line 188
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->handleRegisterListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V

    return-void
.end method

.method private synthetic lambda$unregisterListener$1(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V
    .registers 3

    .line 318
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->handleUnregisterListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V

    return-void
.end method

.method private shouldSkipDiscovery(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)Z
    .registers 9

    .line 285
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getInterfaceIndex()I

    move-result v0

    .line 286
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getNetwork()Landroid/net/Network;

    move-result-object p2

    const/4 v1, 0x0

    if-nez p2, :cond_50

    if-lez v0, :cond_50

    .line 294
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getCreationCapabilitiesBits()J

    move-result-wide v2

    const-wide v4, 0x1000000000L

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long p2, v2, v4

    const/4 v2, 0x1

    if-eqz p2, :cond_20

    move p2, v2

    goto :goto_21

    :cond_20
    move p2, v1

    .line 296
    :goto_21
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getNetwork()Landroid/net/Network;

    move-result-object v3

    if-eqz v3, :cond_29

    if-eqz p2, :cond_2f

    .line 297
    :cond_29
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getInterfaceIndex()I

    move-result p2

    if-eq p2, v0, :cond_50

    .line 298
    :cond_2f
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Skipping "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " as ifIndex "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " was requested."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return v2

    :cond_50
    return v1
.end method

.method private startServiceSearchIfApplicable(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Z)V
    .registers 7

    .line 266
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->ensureRunningOnHandlerThread()V

    .line 267
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->shouldSkipDiscovery(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-void

    .line 272
    :cond_c
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    .line 273
    invoke-virtual {v0, p3, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->get(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    move-result-object v0

    if-nez v0, :cond_1d

    .line 275
    invoke-virtual {p0, p3, p1, p5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->createServiceTypeClient(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    move-result-object v0

    .line 277
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    invoke-virtual {p0, p3, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->put(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)V

    .line 280
    :cond_1d
    invoke-virtual {v0, p4, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->startSendAndReceive(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V

    return-void
.end method


# virtual methods
.method createServiceTypeClient(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;
    .registers 16

    .line 463
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->ensureRunningOnHandlerThread()V

    .line 464
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createServiceTypeClient for type:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getInterfaceIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 467
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v7

    .line 468
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    if-nez v1, :cond_55

    .line 469
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->mdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-direct {v1, v7, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    .line 471
    :cond_55
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->executorProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;

    .line 473
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;->newServiceTypeClientSchedulerExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v4

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 474
    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v6

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v9, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->mdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-object v10, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->offloadCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    move-object v2, p1

    move-object v5, p2

    move v11, p3

    invoke-direct/range {v1 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;-><init>(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Ljava/util/concurrent/ScheduledExecutorService;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;Z)V

    return-object v1
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 526
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Ljava/io/PrintWriter;)V

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->runWithScissorsForDumpIfReady(Ljava/lang/Runnable;)V

    return-void
.end method

.method getServiceCache()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;
    .registers 1

    .line 457
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    return-object p0
.end method

.method public handleProxyOffloadEngineResponse(Landroid/net/nsd/NsdServiceInfo;ZLjava/lang/String;)V
    .registers 6

    .line 398
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->perSocketServiceTypeClients:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    .line 400
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v1

    .line 399
    invoke-static {v0, v1, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->-$$Nest$mgetByServiceTypeAndInterfaceName(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;Ljava/lang/String;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    move-result-object v0

    if-nez v0, :cond_2c

    .line 404
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "No Client Found for service type: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 405
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " and interface: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 404
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    return-void

    .line 407
    :cond_2c
    invoke-virtual {v0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->processProxyOffloadEngineResponse(Landroid/net/nsd/NsdServiceInfo;Z)V

    return-void
.end method

.method public notifyOffloadStart(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 496
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->ensureRunningOnHandlerThread()V

    .line 497
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "notifyOffloadStart for interface:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 498
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    invoke-interface {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->notifyOffloadStart(Ljava/lang/String;)V

    .line 500
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->mdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsSelectiveMdnsResponseOffloadEnabled:Z

    if-nez v0, :cond_26

    .line 501
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 504
    :cond_26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 506
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->getMdnsServiceTypeClientByInterfaceName(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_33
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_47

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    .line 507
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getAllDiscoveryOffloadInfos()Ljava/util/Set;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_33

    :cond_47
    return-object v0
.end method

.method public notifyOffloadStop(Ljava/lang/String;)V
    .registers 2

    .line 519
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->notifyOffloadStop(Ljava/lang/String;)V

    return-void
.end method

.method public onFailedToParseMdnsResponse(IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 6

    .line 429
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->checkAndRunOnHandlerThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onResponseReceived(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 5

    .line 385
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda5;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->checkAndRunOnHandlerThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public registerListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V
    .registers 7

    .line 186
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Registering listener for serviceType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 187
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->checkAndRunOnHandlerThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public unregisterListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V
    .registers 6

    .line 316
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unregistering listener for serviceType:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 317
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->discoveryExecutor:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->checkAndRunOnHandlerThread(Ljava/lang/Runnable;)V

    return-void
.end method
