.class public final Lcom/android/server/thread/NsdPublisher;
.super Lcom/android/server/thread/openthread/INsdPublisher$Stub;
.source "NsdPublisher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/NsdPublisher$RegistrationListener;,
        Lcom/android/server/thread/NsdPublisher$DiscoveryListener;,
        Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;,
        Lcom/android/server/thread/NsdPublisher$HostInfoListener;
    }
.end annotation


# static fields
.field private static final LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mDiscoveryListeners:Landroid/util/SparseArray;

.field private final mDnsResolver:Landroid/net/DnsResolver;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mHandler:Landroid/os/Handler;

.field private final mHostInfoListeners:Landroid/util/SparseArray;

.field private mNetwork:Landroid/net/Network;

.field private final mNetworkToLinkProperties:Ljava/util/Map;

.field private final mNsdManager:Landroid/net/nsd/NsdManager;

.field private final mRegistrationListeners:Landroid/util/SparseArray;

.field private final mServiceInfoListeners:Landroid/util/SparseArray;


# direct methods
.method public static synthetic $r8$lambda$0Ng6CkPTqN6nJf0n7vvk40yz9IE(Lcom/android/server/thread/NsdPublisher;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/NsdPublisher;->lambda$stopHostResolution$9(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$4wKijyxCaBSrR1pWjR_6Dva40tg(Lcom/android/server/thread/NsdPublisher;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/NsdPublisher;->lambda$stopServiceDiscovery$5(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$5xmUpxLdUTsjaqAdF_dGCisnFug(Lcom/android/server/thread/NsdPublisher;Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/NsdPublisher;->lambda$registerService$1(Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Gb5MbQ8si_vlwouLTN4qaJfG4wg(Lcom/android/server/thread/NsdPublisher;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/NsdPublisher;->lambda$resolveHost$8(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ji-fOVmxY-KXc7kNF-zQPHHvcLs(Lcom/android/server/thread/NsdPublisher;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/NsdPublisher;->lambda$stopServiceResolution$7(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$KoxAeJupjdYGhTLxxc8wkc9wE1Q(Lcom/android/server/thread/NsdPublisher;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/thread/NsdPublisher;->lambda$resolveService$6(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$V8hPZ5eyYhY9mkUBMFsNqVfhD3c(Lcom/android/server/thread/NsdPublisher;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/NsdPublisher;->lambda$discoverService$4(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$bCpHramlfT9pnwAezMeeijG-_ZU(Lcom/android/server/thread/NsdPublisher;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->resetInternal()V

    return-void
.end method

.method public static synthetic $r8$lambda$hcTAM4_9raNOxVWv4X0v5RiZa1Q(Lcom/android/server/thread/NsdPublisher;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/NsdPublisher;->lambda$new$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jfcBpy7JFc6tdj7mKDYG9tqHDFU(Lcom/android/server/thread/NsdPublisher;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/thread/NsdPublisher;->lambda$unregister$3(Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$xK9B-YBkeVQtIdpEkKss41ztnA8(Lcom/android/server/thread/NsdPublisher;Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/NsdPublisher;->lambda$registerHost$2(Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmDiscoveryListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mDiscoveryListeners:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHostInfoListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mHostInfoListeners:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkToLinkProperties(Lcom/android/server/thread/NsdPublisher;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mNetworkToLinkProperties:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRegistrationListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mRegistrationListeners:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmServiceInfoListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mServiceInfoListeners:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/NsdPublisher;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->checkOnHandlerThread()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 66
    const-class v0, Lcom/android/server/thread/NsdPublisher;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/thread/NsdPublisher;->TAG:Ljava/lang/String;

    .line 67
    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkLogger;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    sput-object v0, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-void
.end method

.method public constructor <init>(Landroid/net/nsd/NsdManager;Landroid/net/DnsResolver;Landroid/os/Handler;Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/nsd/NsdManager;",
            "Landroid/net/DnsResolver;",
            "Landroid/os/Handler;",
            "Ljava/util/Map<",
            "Landroid/net/Network;",
            "Landroid/net/LinkProperties;",
            ">;)V"
        }
    .end annotation

    .line 86
    invoke-direct {p0}, Lcom/android/server/thread/openthread/INsdPublisher$Stub;-><init>()V

    .line 76
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mRegistrationListeners:Landroid/util/SparseArray;

    .line 77
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mDiscoveryListeners:Landroid/util/SparseArray;

    .line 78
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mServiceInfoListeners:Landroid/util/SparseArray;

    .line 79
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mHostInfoListeners:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 87
    iput-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mNetwork:Landroid/net/Network;

    .line 88
    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher;->mNsdManager:Landroid/net/nsd/NsdManager;

    .line 89
    iput-object p2, p0, Lcom/android/server/thread/NsdPublisher;->mDnsResolver:Landroid/net/DnsResolver;

    .line 90
    iput-object p3, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    .line 91
    new-instance p1, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda10;

    invoke-direct {p1, p0}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/thread/NsdPublisher;)V

    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher;->mExecutor:Ljava/util/concurrent/Executor;

    .line 92
    iput-object p4, p0, Lcom/android/server/thread/NsdPublisher;->mNetworkToLinkProperties:Ljava/util/Map;

    return-void
.end method

.method private static buildServiceInfoForHost(Ljava/lang/String;Ljava/util/List;)Landroid/net/nsd/NsdServiceInfo;
    .registers 4

    .line 158
    new-instance v0, Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v0}, Landroid/net/nsd/NsdServiceInfo;-><init>()V

    .line 160
    invoke-virtual {v0, p0}, Landroid/net/nsd/NsdServiceInfo;->setHostname(Ljava/lang/String;)V

    .line 161
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {p0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 162
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 163
    invoke-static {v1}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 165
    :cond_29
    invoke-virtual {v0, p0}, Landroid/net/nsd/NsdServiceInfo;->setHostAddresses(Ljava/util/List;)V

    return-object v0
.end method

.method private static buildServiceInfoForService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/util/List;)Landroid/net/nsd/NsdServiceInfo;
    .registers 7

    .line 133
    new-instance v0, Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v0}, Landroid/net/nsd/NsdServiceInfo;-><init>()V

    .line 135
    invoke-virtual {v0, p1}, Landroid/net/nsd/NsdServiceInfo;->setServiceName(Ljava/lang/String;)V

    .line 136
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_11

    .line 137
    invoke-virtual {v0, p0}, Landroid/net/nsd/NsdServiceInfo;->setHostname(Ljava/lang/String;)V

    .line 139
    :cond_11
    invoke-virtual {v0, p2}, Landroid/net/nsd/NsdServiceInfo;->setServiceType(Ljava/lang/String;)V

    .line 140
    invoke-virtual {v0, p4}, Landroid/net/nsd/NsdServiceInfo;->setPort(I)V

    .line 141
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0, p3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p0}, Landroid/net/nsd/NsdServiceInfo;->setSubtypes(Ljava/util/Set;)V

    .line 142
    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_23
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_37

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/thread/openthread/DnsTxtAttribute;

    .line 143
    iget-object p2, p1, Lcom/android/server/thread/openthread/DnsTxtAttribute;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/thread/openthread/DnsTxtAttribute;->value:[B

    invoke-virtual {v0, p2, p1}, Landroid/net/nsd/NsdServiceInfo;->setAttribute(Ljava/lang/String;[B)V

    goto :goto_23

    :cond_37
    return-object v0
.end method

.method private checkOnHandlerThread()V
    .registers 2

    .line 360
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne p0, v0, :cond_11

    return-void

    .line 362
    :cond_11
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Not running on handler Thread: "

    invoke-static {v0, p0}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private discoverServiceInternal(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;I)V
    .registers 7

    .line 226
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->checkOnHandlerThread()V

    .line 227
    sget-object v0, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Discovering services. Listener ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", service type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 229
    new-instance v0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;

    invoke-direct {v0, p0, p3, p1, p2}, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;-><init>(Lcom/android/server/thread/NsdPublisher;ILjava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;)V

    .line 230
    iget-object p2, p0, Lcom/android/server/thread/NsdPublisher;->mDiscoveryListeners:Landroid/util/SparseArray;

    invoke-virtual {p2, p3, v0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 231
    new-instance p2, Landroid/net/nsd/DiscoveryRequest$Builder;

    invoke-direct {p2, p1}, Landroid/net/nsd/DiscoveryRequest$Builder;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 232
    invoke-virtual {p2, p1}, Landroid/net/nsd/DiscoveryRequest$Builder;->setNetwork(Landroid/net/Network;)Landroid/net/nsd/DiscoveryRequest$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/nsd/DiscoveryRequest$Builder;->build()Landroid/net/nsd/DiscoveryRequest;

    move-result-object p1

    .line 233
    iget-object p2, p0, Lcom/android/server/thread/NsdPublisher;->mNsdManager:Landroid/net/nsd/NsdManager;

    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-virtual {p2, p1, p0, v0}, Landroid/net/nsd/NsdManager;->discoverServices(Landroid/net/nsd/DiscoveryRequest;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$DiscoveryListener;)V

    return-void
.end method

.method private synthetic lambda$discoverService$4(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;I)V
    .registers 4

    .line 221
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/NsdPublisher;->discoverServiceInternal(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;I)V

    return-void
.end method

.method private synthetic lambda$new$0(Ljava/lang/Runnable;)V
    .registers 2

    .line 91
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$registerHost$2(Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 5

    .line 153
    const-string v0, "host"

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/thread/NsdPublisher;->registerInternal(Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;ILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$registerService$1(Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 5

    .line 123
    const-string v0, "service"

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/thread/NsdPublisher;->registerInternal(Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;ILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$resolveHost$8(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;I)V
    .registers 4

    .line 315
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/NsdPublisher;->resolveHostInternal(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;I)V

    return-void
.end method

.method private synthetic lambda$resolveService$6(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V
    .registers 5

    .line 260
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/thread/NsdPublisher;->resolveServiceInternal(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V

    return-void
.end method

.method private synthetic lambda$stopHostResolution$9(I)V
    .registers 2

    .line 340
    invoke-direct {p0, p1}, Lcom/android/server/thread/NsdPublisher;->stopHostResolutionInternal(I)V

    return-void
.end method

.method private synthetic lambda$stopServiceDiscovery$5(I)V
    .registers 2

    .line 238
    invoke-direct {p0, p1}, Lcom/android/server/thread/NsdPublisher;->stopServiceDiscoveryInternal(I)V

    return-void
.end method

.method private synthetic lambda$stopServiceResolution$7(I)V
    .registers 2

    .line 287
    invoke-direct {p0, p1}, Lcom/android/server/thread/NsdPublisher;->stopServiceResolutionInternal(I)V

    return-void
.end method

.method private synthetic lambda$unregister$3(Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 3

    .line 194
    invoke-virtual {p0, p1, p2}, Lcom/android/server/thread/NsdPublisher;->unregisterInternal(Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    return-void
.end method

.method public static newInstance(Landroid/content/Context;Landroid/os/Handler;Ljava/util/Map;)Lcom/android/server/thread/NsdPublisher;
    .registers 5

    .line 99
    new-instance v0, Lcom/android/server/thread/NsdPublisher;

    const-class v1, Landroid/net/nsd/NsdManager;

    .line 100
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/nsd/NsdManager;

    .line 101
    invoke-static {}, Landroid/net/DnsResolver;->getInstance()Landroid/net/DnsResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/android/server/thread/NsdPublisher;-><init>(Landroid/net/nsd/NsdManager;Landroid/net/DnsResolver;Landroid/os/Handler;Ljava/util/Map;)V

    return-object v0
.end method

.method private registerInternal(Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;ILjava/lang/String;)V
    .registers 8

    .line 175
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->checkOnHandlerThread()V

    .line 176
    sget-object v0, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Registering "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ". Listener ID: "

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, ", serviceInfo: "

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 183
    new-instance p4, Lcom/android/server/thread/NsdPublisher$RegistrationListener;

    invoke-direct {p4, p0, p1, p3, p2}, Lcom/android/server/thread/NsdPublisher$RegistrationListener;-><init>(Lcom/android/server/thread/NsdPublisher;Landroid/net/nsd/NsdServiceInfo;ILcom/android/server/thread/openthread/INsdStatusReceiver;)V

    .line 184
    iget-object p2, p0, Lcom/android/server/thread/NsdPublisher;->mRegistrationListeners:Landroid/util/SparseArray;

    invoke-virtual {p2, p3, p4}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 186
    :try_start_30
    iget-object p2, p0, Lcom/android/server/thread/NsdPublisher;->mNsdManager:Landroid/net/nsd/NsdManager;

    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mExecutor:Ljava/util/concurrent/Executor;

    const/4 p3, 0x1

    invoke-virtual {p2, p1, p3, p0, p4}, Landroid/net/nsd/NsdManager;->registerService(Landroid/net/nsd/NsdServiceInfo;ILjava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$RegistrationListener;)V
    :try_end_38
    .catch Ljava/lang/IllegalArgumentException; {:try_start_30 .. :try_end_38} :catch_39

    return-void

    :catch_39
    move-exception p0

    .line 188
    sget-object p2, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Failed to register service. serviceInfo: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    .line 189
    invoke-virtual {p4, p1, p0}, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->onRegistrationFailed(Landroid/net/nsd/NsdServiceInfo;I)V

    return-void
.end method

.method private resetInternal()V
    .registers 6

    .line 372
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->checkOnHandlerThread()V

    const/4 v0, 0x0

    .line 373
    :goto_4
    iget-object v1, p0, Lcom/android/server/thread/NsdPublisher;->mRegistrationListeners:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_57

    .line 375
    :try_start_c
    iget-object v1, p0, Lcom/android/server/thread/NsdPublisher;->mNsdManager:Landroid/net/nsd/NsdManager;

    iget-object v2, p0, Lcom/android/server/thread/NsdPublisher;->mRegistrationListeners:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/nsd/NsdManager$RegistrationListener;

    invoke-virtual {v1, v2}, Landroid/net/nsd/NsdManager;->unregisterService(Landroid/net/nsd/NsdManager$RegistrationListener;)V
    :try_end_19
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_19} :catch_1a

    goto :goto_54

    :catch_1a
    move-exception v1

    .line 377
    sget-object v2, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to unregister. Listener ID: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/thread/NsdPublisher;->mRegistrationListeners:Landroid/util/SparseArray;

    .line 380
    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " serviceInfo: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/thread/NsdPublisher;->mRegistrationListeners:Landroid/util/SparseArray;

    .line 382
    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/thread/NsdPublisher$RegistrationListener;

    invoke-static {v4}, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->-$$Nest$fgetmServiceInfo(Lcom/android/server/thread/NsdPublisher$RegistrationListener;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 377
    invoke-virtual {v2, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    :goto_54
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 387
    :cond_57
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mRegistrationListeners:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method private resolveHostInternal(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;I)V
    .registers 15

    .line 320
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->checkOnHandlerThread()V

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".local"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 323
    new-instance v7, Landroid/os/CancellationSignal;

    invoke-direct {v7}, Landroid/os/CancellationSignal;-><init>()V

    .line 324
    new-instance v5, Lcom/android/server/thread/NsdPublisher$HostInfoListener;

    move-object v6, p0

    move-object v8, p2

    move v10, p3

    move-object v9, v7

    move-object v7, p1

    invoke-direct/range {v5 .. v10}, Lcom/android/server/thread/NsdPublisher$HostInfoListener;-><init>(Lcom/android/server/thread/NsdPublisher;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;Landroid/os/CancellationSignal;I)V

    move-object v7, v9

    .line 326
    iget-object v2, p0, Lcom/android/server/thread/NsdPublisher;->mDnsResolver:Landroid/net/DnsResolver;

    iget-object v3, p0, Lcom/android/server/thread/NsdPublisher;->mNetwork:Landroid/net/Network;

    move-object v8, v5

    const/4 v5, 0x4

    iget-object v6, p0, Lcom/android/server/thread/NsdPublisher;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-virtual/range {v2 .. v8}, Landroid/net/DnsResolver;->query(Landroid/net/Network;Ljava/lang/String;ILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V

    move-object v5, v8

    .line 333
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mHostInfoListeners:Landroid/util/SparseArray;

    invoke-virtual {p0, v10, v5}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 335
    sget-object p0, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Resolving host. Listener ID: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", hostname: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void
.end method

.method private resolveServiceInternal(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V
    .registers 9

    .line 265
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->checkOnHandlerThread()V

    .line 267
    new-instance v0, Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v0}, Landroid/net/nsd/NsdServiceInfo;-><init>()V

    .line 268
    invoke-virtual {v0, p1}, Landroid/net/nsd/NsdServiceInfo;->setServiceName(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v0, p2}, Landroid/net/nsd/NsdServiceInfo;->setServiceType(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 270
    invoke-virtual {v0, v1}, Landroid/net/nsd/NsdServiceInfo;->setNetwork(Landroid/net/Network;)V

    .line 271
    sget-object v1, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Resolving service. Listener ID: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", service name: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", service type: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 280
    new-instance p1, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;

    invoke-direct {p1, p0, v0, p4, p3}, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;-><init>(Lcom/android/server/thread/NsdPublisher;Landroid/net/nsd/NsdServiceInfo;ILcom/android/server/thread/openthread/INsdResolveServiceCallback;)V

    .line 281
    iget-object p2, p0, Lcom/android/server/thread/NsdPublisher;->mServiceInfoListeners:Landroid/util/SparseArray;

    invoke-virtual {p2, p4, p1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 282
    iget-object p2, p0, Lcom/android/server/thread/NsdPublisher;->mNsdManager:Landroid/net/nsd/NsdManager;

    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-virtual {p2, v0, p0, p1}, Landroid/net/nsd/NsdManager;->registerServiceInfoCallback(Landroid/net/nsd/NsdServiceInfo;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$ServiceInfoCallback;)V

    return-void
.end method

.method private stopHostResolutionInternal(I)V
    .registers 6

    .line 344
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->checkOnHandlerThread()V

    .line 346
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mHostInfoListeners:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/thread/NsdPublisher$HostInfoListener;

    if-nez v0, :cond_26

    .line 348
    sget-object p0, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to stop host resolution. Listener ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ". The listener is null."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    return-void

    .line 354
    :cond_26
    sget-object v1, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Stopping host resolution. Listener: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 355
    invoke-virtual {v0}, Lcom/android/server/thread/NsdPublisher$HostInfoListener;->cancel()V

    .line 356
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mHostInfoListeners:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method private stopServiceDiscoveryInternal(I)V
    .registers 5

    .line 242
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->checkOnHandlerThread()V

    .line 244
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mDiscoveryListeners:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/thread/NsdPublisher$DiscoveryListener;

    if-nez v0, :cond_26

    .line 246
    sget-object p0, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to stop service discovery. Listener ID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ". The listener is null."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    return-void

    .line 253
    :cond_26
    sget-object p1, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stopping service discovery. Listener: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 254
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mNsdManager:Landroid/net/nsd/NsdManager;

    invoke-virtual {p0, v0}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V

    return-void
.end method

.method private stopServiceResolutionInternal(I)V
    .registers 5

    .line 291
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->checkOnHandlerThread()V

    .line 293
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mServiceInfoListeners:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/thread/NsdPublisher$ServiceInfoListener;

    if-nez v0, :cond_26

    .line 295
    sget-object p0, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to stop service resolution. Listener ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ". The listener is null."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    return-void

    .line 302
    :cond_26
    sget-object p1, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stopping service resolution. Listener: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 305
    :try_start_39
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mNsdManager:Landroid/net/nsd/NsdManager;

    invoke-virtual {p0, v0}, Landroid/net/nsd/NsdManager;->unregisterServiceInfoCallback(Landroid/net/nsd/NsdManager$ServiceInfoCallback;)V
    :try_end_3e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_39 .. :try_end_3e} :catch_3f

    return-void

    .line 307
    :catch_3f
    sget-object p0, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Failed to stop the service resolution because it\'s already stopped. Listener: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public discoverService(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;I)V
    .registers 6

    .line 221
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/thread/NsdPublisher;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onOtDaemonDied()V
    .registers 1

    .line 392
    invoke-virtual {p0}, Lcom/android/server/thread/NsdPublisher;->reset()V

    return-void
.end method

.method public registerHost(Ljava/lang/String;Ljava/util/List;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 6

    .line 152
    invoke-static {p1, p2}, Lcom/android/server/thread/NsdPublisher;->buildServiceInfoForHost(Ljava/lang/String;Ljava/util/List;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object p1

    .line 153
    iget-object p2, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1, p3, p4}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/thread/NsdPublisher;Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public registerService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/util/List;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 9

    .line 122
    invoke-static/range {p1 .. p6}, Lcom/android/server/thread/NsdPublisher;->buildServiceInfoForService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/util/List;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object p1

    .line 123
    iget-object p2, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    new-instance p3, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;

    invoke-direct {p3, p0, p1, p7, p8}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/thread/NsdPublisher;Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public reset()V
    .registers 3

    .line 368
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/thread/NsdPublisher;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public resolveHost(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;I)V
    .registers 6

    .line 315
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/thread/NsdPublisher;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public resolveService(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V
    .registers 12

    .line 260
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/thread/NsdPublisher;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setNetworkForHostResolution(Landroid/net/Network;)V
    .registers 2

    .line 108
    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher;->mNetwork:Landroid/net/Network;

    return-void
.end method

.method public stopHostResolution(I)V
    .registers 4

    .line 340
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/thread/NsdPublisher;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stopServiceDiscovery(I)V
    .registers 4

    .line 238
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/thread/NsdPublisher;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stopServiceResolution(I)V
    .registers 4

    .line 287
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/thread/NsdPublisher;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public unregister(Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 5

    .line 194
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/thread/NsdPublisher;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public unregisterInternal(Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 7

    .line 198
    invoke-direct {p0}, Lcom/android/server/thread/NsdPublisher;->checkOnHandlerThread()V

    .line 199
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher;->mRegistrationListeners:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;

    if-nez v0, :cond_26

    .line 201
    sget-object p0, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to unregister service. Listener ID: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " The registrationListener is empty."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    return-void

    .line 209
    :cond_26
    sget-object v1, Lcom/android/server/thread/NsdPublisher;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unregistering service. Listener ID: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " serviceInfo: "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->-$$Nest$fgetmServiceInfo(Lcom/android/server/thread/NsdPublisher$RegistrationListener;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 215
    invoke-virtual {v0, p1}, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->addUnregistrationReceiver(Lcom/android/server/thread/openthread/INsdStatusReceiver;)V

    .line 216
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher;->mNsdManager:Landroid/net/nsd/NsdManager;

    invoke-virtual {p0, v0}, Landroid/net/nsd/NsdManager;->unregisterService(Landroid/net/nsd/NsdManager$RegistrationListener;)V

    return-void
.end method
