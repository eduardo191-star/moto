.class public final Lcom/android/server/thread/ThreadNetworkFactory;
.super Landroid/net/connectivity/android/net/NetworkFactory;
.source "ThreadNetworkFactory.java"


# static fields
.field private static final LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# instance fields
.field private final mActiveRequests:Ljava/util/List;

.field private mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;


# direct methods
.method static bridge synthetic -$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/thread/ThreadNetworkFactory;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 49
    const-string v0, "ThreadNetworkFactory"

    .line 50
    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkLogger;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    sput-object v0, Lcom/android/server/thread/ThreadNetworkFactory;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 5

    .line 61
    sget-object v0, Lcom/android/server/thread/ThreadNetworkFactory;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/android/server/thread/ThreadNetworkFactory;->createBaseCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v1

    invoke-direct {p0, p2, p1, v0, v1}, Landroid/net/connectivity/android/net/NetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    .line 51
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mActiveRequests:Ljava/util/List;

    const/4 p1, 0x0

    .line 62
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    return-void
.end method

.method private static createBaseCapabilities()Landroid/net/NetworkCapabilities;
    .registers 2

    .line 71
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/16 v1, 0x9

    .line 72
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x24

    .line 73
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xb

    .line 74
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x12

    .line 75
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x14

    .line 76
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x15

    .line 77
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x1c

    .line 78
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x64

    .line 79
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 80
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    new-instance v1, Landroid/net/MatchAllNetworkSpecifier;

    invoke-direct {v1}, Landroid/net/MatchAllNetworkSpecifier;-><init>()V

    .line 82
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 83
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0
.end method

.method private join(Landroid/net/thread/ThreadNetworkSpecifier;)V
    .registers 3

    .line 110
    new-instance v0, Lcom/android/server/thread/ThreadNetworkFactory$1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkFactory$1;-><init>(Lcom/android/server/thread/ThreadNetworkFactory;Landroid/net/thread/ThreadNetworkSpecifier;)V

    .line 122
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-virtual {p0, p1, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->joinWithSpecifier(Landroid/net/thread/ThreadNetworkSpecifier;Landroid/os/OutcomeReceiver;)V

    return-void
.end method

.method private leave(Landroid/net/NetworkRequest;)V
    .registers 3

    .line 146
    new-instance v0, Lcom/android/server/thread/ThreadNetworkFactory$2;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkFactory$2;-><init>(Lcom/android/server/thread/ThreadNetworkFactory;Landroid/net/NetworkRequest;)V

    .line 161
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    invoke-virtual {p0, v0}, Lcom/android/server/thread/ThreadNetworkControllerService;->leave(Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V

    return-void
.end method

.method public static newInstance(Landroid/content/Context;Landroid/os/Looper;)Lcom/android/server/thread/ThreadNetworkFactory;
    .registers 3

    .line 56
    new-instance v0, Lcom/android/server/thread/ThreadNetworkFactory;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkFactory;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    return-object v0
.end method


# virtual methods
.method public acceptRequest(Landroid/net/NetworkRequest;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method initialize(Lcom/android/server/thread/ThreadNetworkControllerService;)V
    .registers 2

    .line 66
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    return-void
.end method

.method public needNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 5

    .line 94
    sget-object v0, Lcom/android/server/thread/ThreadNetworkFactory;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "network request is received for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    const/16 v0, 0x9

    .line 95
    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest;->hasTransport(I)Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_34

    .line 99
    :cond_1c
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    instance-of v1, v0, Landroid/net/thread/ThreadNetworkSpecifier;

    if-eqz v1, :cond_34

    check-cast v0, Landroid/net/thread/ThreadNetworkSpecifier;

    .line 100
    invoke-virtual {v0}, Landroid/net/thread/ThreadNetworkSpecifier;->getActiveOperationalDataset()Landroid/net/thread/ActiveOperationalDataset;

    move-result-object v1

    if-eqz v1, :cond_34

    .line 101
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mActiveRequests:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkFactory;->join(Landroid/net/thread/ThreadNetworkSpecifier;)V

    :cond_34
    :goto_34
    return-void
.end method

.method public releaseNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 5

    .line 127
    sget-object v0, Lcom/android/server/thread/ThreadNetworkFactory;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "network release request is received for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 128
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mActiveRequests:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 129
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpect release of untracked request "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->w(Ljava/lang/String;)V

    return-void

    .line 133
    :cond_2d
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mActiveRequests:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkRequest;

    .line 134
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mActiveRequests:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 136
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mActiveRequests:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 137
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkFactory;->leave(Landroid/net/NetworkRequest;)V

    return-void

    .line 138
    :cond_4a
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mActiveRequests:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->getLast()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_67

    .line 141
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkFactory;->mActiveRequests:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->getLast()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkRequest;

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object p1

    check-cast p1, Landroid/net/thread/ThreadNetworkSpecifier;

    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkFactory;->join(Landroid/net/thread/ThreadNetworkSpecifier;)V

    :cond_67
    return-void
.end method
