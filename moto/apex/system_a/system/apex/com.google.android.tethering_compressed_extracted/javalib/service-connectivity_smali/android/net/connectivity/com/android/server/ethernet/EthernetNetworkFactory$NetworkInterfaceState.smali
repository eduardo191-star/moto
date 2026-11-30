.class Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;
.super Ljava/lang/Object;
.source "EthernetNetworkFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NetworkInterfaceState"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$LocalNetworkOfferCallback;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkOfferCallback;
    }
.end annotation


# static fields
.field private static final LOCAL_NCM_CAPABILITIES:Landroid/net/NetworkCapabilities;

.field private static final NETWORK_SCORE:Landroid/net/NetworkScore;

.field private static sTcpBufferSizes:Ljava/lang/String;

.field private static final sTransports:Landroid/util/SparseArray;


# instance fields
.field private mCapabilities:Landroid/net/NetworkCapabilities;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private volatile mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

.field private mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

.field private mIpConfig:Landroid/net/IpConfiguration;

.field private mLegacyType:I

.field private mLinkProperties:Landroid/net/LinkProperties;

.field private mLinkUp:Z

.field private mLocalNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

.field private mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

.field private mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;

.field private mNetworkAgentCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;

.field private mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

.field private final mNetworkProvider:Landroid/net/NetworkProvider;

.field private final mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

.field private final mRequestTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;

.field private final mTrackingReason:Ljava/util/EnumSet;


# direct methods
.method public static synthetic $r8$lambda$SULBKEgLO_bDZf8wN4-pCLpguNg(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->lambda$maybeRegisterOrUpdateNetworkOffer$1(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cGhh9I3Es4Edt5CtxeH6NYU5Wxw(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->lambda$maybeRegisterLocalNetworkOffer$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpClient(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/android/net/ip/IpClientManager;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpClientCallback(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLinkUp(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkUp:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLocalNetworkOfferCallback(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/NetworkProvider$NetworkOfferCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLocalNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkAgentCallback(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgentCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkOfferCallback(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/NetworkProvider$NetworkOfferCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPort(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequestTracker(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mRequestTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIpClient(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/android/net/ip/IpClientManager;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleOnLinkPropertiesChange(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->handleOnLinkPropertiesChange(Landroid/net/LinkProperties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleOnProvisioningFailure(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->handleOnProvisioningFailure()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleOnProvisioningSuccess(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->handleOnProvisioningSuccess(Landroid/net/LinkProperties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleOnReachabilityLost(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->handleOnReachabilityLost(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monRequestTrackerUpdate(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->onRequestTrackerUpdate()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstop(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->stop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$munregisterNetworkOfferAndStop(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->unregisterNetworkOfferAndStop()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 283
    new-instance v0, Landroid/net/NetworkScore$Builder;

    invoke-direct {v0}, Landroid/net/NetworkScore$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/net/NetworkScore$Builder;->build()Landroid/net/NetworkScore;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->NETWORK_SCORE:Landroid/net/NetworkScore;

    .line 293
    invoke-static {}, Landroid/net/NetworkCapabilities$Builder;->withoutDefaultCapabilities()Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x8

    .line 294
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x25

    .line 295
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x14

    .line 296
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xb

    .line 297
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x12

    .line 298
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x15

    .line 299
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x1c

    .line 300
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xf

    .line 301
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 302
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->LOCAL_NCM_CAPABILITIES:Landroid/net/NetworkCapabilities;

    const/4 v0, 0x0

    .line 313
    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->sTcpBufferSizes:Ljava/lang/String;

    .line 333
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->sTransports:Landroid/util/SparseArray;

    const/16 v1, 0x9

    .line 336
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    .line 335
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x7

    .line 338
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    .line 337
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x1

    .line 339
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x0

    .line 341
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 340
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, -0x1

    .line 342
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v2, 0x5

    .line 343
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Ljava/util/EnumSet;Landroid/os/Handler;Landroid/content/Context;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;)V
    .registers 11

    .line 542
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    new-instance v0, Landroid/net/LinkProperties;

    invoke-direct {v0}, Landroid/net/LinkProperties;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    .line 357
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;->NONE:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    .line 435
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mRequestTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;

    .line 543
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    .line 544
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mTrackingReason:Ljava/util/EnumSet;

    .line 545
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p5

    check-cast p1, Landroid/net/IpConfiguration;

    iput-object p5, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    .line 546
    invoke-static {p6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p6

    check-cast p1, Landroid/net/NetworkCapabilities;

    iput-object p6, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    .line 547
    invoke-static {p6}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->getLegacyType(Landroid/net/NetworkCapabilities;)I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLegacyType:I

    .line 548
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mHandler:Landroid/os/Handler;

    .line 549
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mContext:Landroid/content/Context;

    .line 550
    iput-object p7, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkProvider:Landroid/net/NetworkProvider;

    .line 551
    iput-object p8, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

    return-void
.end method

.method private static getLegacyType(I)I
    .registers 3

    .line 569
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->sTransports:Landroid/util/SparseArray;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static getLegacyType(Landroid/net/NetworkCapabilities;)I
    .registers 2

    .line 573
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object p0

    .line 574
    array-length v0, p0

    if-lez v0, :cond_f

    const/4 v0, 0x0

    .line 575
    aget p0, p0, v0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->getLegacyType(I)I

    move-result p0

    return p0

    .line 579
    :cond_f
    new-instance p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$ConfigurationException;

    const-string v0, "Network Capabilities do not have an associated transport type."

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$ConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private handleOnLinkPropertiesChange(Landroid/net/LinkProperties;)V
    .registers 2

    .line 715
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    .line 716
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;

    if-eqz p0, :cond_9

    .line 717
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;->sendLinkPropertiesImpl(Landroid/net/LinkProperties;)V

    :cond_9
    return-void
.end method

.method private handleOnProvisioningFailure()V
    .registers 3

    .line 706
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;->getNetworkInterfaceByName(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;

    move-result-object v0

    if-nez v0, :cond_29

    .line 707
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " is no longer available."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 711
    :cond_29
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->maybeRestart()V

    return-void
.end method

.method private handleOnProvisioningSuccess(Landroid/net/LinkProperties;)V
    .registers 10

    .line 677
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    .line 681
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;->GLOBAL:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    if-ne p1, v0, :cond_30

    .line 683
    new-instance p1, Landroid/net/NetworkAgentConfig$Builder;

    invoke-direct {p1}, Landroid/net/NetworkAgentConfig$Builder;-><init>()V

    iget v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLegacyType:I

    .line 684
    invoke-virtual {p1, v0}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyType(I)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    const-string v0, "Ethernet"

    .line 685
    invoke-virtual {p1, v0}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyTypeName(Ljava/lang/String;)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    .line 686
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/MacAddress;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyExtraInfo(Ljava/lang/String;)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    .line 687
    invoke-virtual {p1}, Landroid/net/NetworkAgentConfig$Builder;->build()Landroid/net/NetworkAgentConfig;

    move-result-object p1

    .line 688
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    :goto_2d
    move-object v5, p1

    move-object v3, v0

    goto :goto_3c

    .line 690
    :cond_30
    new-instance p1, Landroid/net/NetworkAgentConfig$Builder;

    invoke-direct {p1}, Landroid/net/NetworkAgentConfig$Builder;-><init>()V

    invoke-virtual {p1}, Landroid/net/NetworkAgentConfig$Builder;->build()Landroid/net/NetworkAgentConfig;

    move-result-object p1

    .line 691
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->LOCAL_NCM_CAPABILITIES:Landroid/net/NetworkCapabilities;

    goto :goto_2d

    .line 694
    :goto_3c
    new-instance v7, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;

    const/4 p1, 0x0

    invoke-direct {v7, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkAgentCallback;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory-IA;)V

    iput-object v7, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgentCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;

    .line 695
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mContext:Landroid/content/Context;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkProvider:Landroid/net/NetworkProvider;

    invoke-virtual/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;->makeEthernetNetworkAgent(Landroid/content/Context;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;

    .line 697
    invoke-virtual {p1}, Landroid/net/NetworkAgent;->register()Landroid/net/Network;

    .line 698
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;

    invoke-virtual {p0}, Landroid/net/NetworkAgent;->markConnected()V

    return-void
.end method

.method private handleOnReachabilityLost(Ljava/lang/String;)V
    .registers 5

    .line 722
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleOnReachabilityLost "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-virtual {p1}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object p1

    sget-object v0, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    if-ne p1, v0, :cond_20

    return-void

    .line 736
    :cond_20
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->maybeRestart()V

    return-void
.end method

.method private synthetic lambda$maybeRegisterLocalNetworkOffer$0(Ljava/lang/Runnable;)V
    .registers 2

    .line 798
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$maybeRegisterOrUpdateNetworkOffer$1(Ljava/lang/Runnable;)V
    .registers 2

    .line 812
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private maybeRegisterLocalNetworkOffer()V
    .registers 5

    .line 784
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mTrackingReason:Ljava/util/EnumSet;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->NCM:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 786
    :cond_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLocalNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    if-nez v0, :cond_2d

    .line 796
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$LocalNetworkOfferCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$LocalNetworkOfferCallback;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLocalNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    .line 797
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkProvider:Landroid/net/NetworkProvider;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->NETWORK_SCORE:Landroid/net/NetworkScore;

    new-instance v2, Landroid/net/NetworkCapabilities;

    sget-object v3, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->LOCAL_NCM_CAPABILITIES:Landroid/net/NetworkCapabilities;

    invoke-direct {v2, v3}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    new-instance v3, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLocalNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/net/NetworkProvider;->registerNetworkOffer(Landroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Ljava/util/concurrent/Executor;Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    return-void

    .line 787
    :cond_2d
    const-string p0, "Local network offer cannot be updated"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private maybeRegisterOrUpdateNetworkOffer()V
    .registers 5

    .line 805
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mTrackingReason:Ljava/util/EnumSet;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 808
    :cond_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    if-nez v0, :cond_17

    .line 809
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkOfferCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkOfferCallback;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    .line 811
    :cond_17
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkProvider:Landroid/net/NetworkProvider;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->NETWORK_SCORE:Landroid/net/NetworkScore;

    new-instance v2, Landroid/net/NetworkCapabilities;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    invoke-direct {v2, v3}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    new-instance v3, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/net/NetworkProvider;->registerNetworkOffer(Landroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Ljava/util/concurrent/Executor;Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    return-void
.end method

.method private onRequestTrackerUpdate()V
    .registers 3

    .line 476
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mRequestTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;->getNetworkNeededMode()Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    move-result-object v0

    .line 477
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    if-ne v1, v0, :cond_b

    goto :goto_15

    .line 480
    :cond_b
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->stop()V

    .line 481
    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;->NONE:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    if-eq v0, v1, :cond_15

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->start(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;)V

    :cond_15
    :goto_15
    return-void
.end method

.method private setCapabilities(Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 584
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0, p1}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    .line 585
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->getLegacyType(Landroid/net/NetworkCapabilities;)I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLegacyType:I

    .line 587
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkUp:Z

    if-eqz p1, :cond_14

    .line 590
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->maybeRegisterOrUpdateNetworkOffer()V

    :cond_14
    return-void
.end method

.method private start(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;)V
    .registers 5

    .line 628
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;->NONE:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    if-ne v0, v1, :cond_c6

    if-eq p1, v1, :cond_c0

    .line 630
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    .line 632
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    if-eqz p1, :cond_18

    .line 633
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "IpClient already started"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 637
    :cond_18
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Starting Ethernet IpClient(%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    new-instance p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory-IA;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    .line 641
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mContext:Landroid/content/Context;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    invoke-virtual {p1, v0, v1, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;->makeIpClient(Landroid/content/Context;Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IpClientCallbacks;)V

    .line 642
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->-$$Nest$mawaitIpClientStart(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;)V

    .line 645
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;->GLOBAL:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    if-ne p1, v0, :cond_89

    .line 646
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-virtual {p1}, Landroid/net/IpConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object p1

    sget-object v1, Landroid/net/IpConfiguration$ProxySettings;->STATIC:Landroid/net/IpConfiguration$ProxySettings;

    if-eq p1, v1, :cond_61

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    .line 647
    invoke-virtual {p1}, Landroid/net/IpConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object p1

    sget-object v1, Landroid/net/IpConfiguration$ProxySettings;->PAC:Landroid/net/IpConfiguration$ProxySettings;

    if-ne p1, v1, :cond_6c

    .line 648
    :cond_61
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-virtual {v1}, Landroid/net/IpConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/net/connectivity/android/net/ip/IpClientManager;->setHttpProxy(Landroid/net/ProxyInfo;)Z

    .line 651
    :cond_6c
    sget-object p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->sTcpBufferSizes:Ljava/lang/String;

    if-nez p1, :cond_7a

    .line 652
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;->getTcpBufferSizesFromResource(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->sTcpBufferSizes:Ljava/lang/String;

    .line 654
    :cond_7a
    sget-object p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->sTcpBufferSizes:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_89

    .line 655
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->sTcpBufferSizes:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/net/connectivity/android/net/ip/IpClientManager;->setTcpBufferSizes(Ljava/lang/String;)Z

    .line 659
    :cond_89
    new-instance p1, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    invoke-direct {p1}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;-><init>()V

    const/4 v1, 0x0

    .line 660
    invoke-virtual {p1, v1}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->withProvisioningTimeoutMs(I)Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p1

    .line 662
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    if-ne v1, v0, :cond_aa

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-virtual {v0}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v0

    sget-object v1, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    if-ne v0, v1, :cond_aa

    .line 664
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-virtual {v0}, Landroid/net/IpConfiguration;->getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->withStaticConfiguration(Landroid/net/StaticIpConfiguration;)Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    .line 668
    :cond_aa
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;->LOCAL:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    if-ne v0, v1, :cond_b6

    .line 669
    invoke-virtual {p1}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->withoutIPv4()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    .line 670
    invoke-virtual {p1}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->withIpv6LinkLocalOnly()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    .line 673
    :cond_b6
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    invoke-virtual {p1}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->build()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ip/IpClientManager;->startProvisioning(Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;)Z

    return-void

    .line 629
    :cond_c0
    const-string p0, "Can\'t use Mode.NONE"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 628
    :cond_c6
    const-string p0, "Forgot to call stop()"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private stop()V
    .registers 3

    .line 763
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 764
    invoke-virtual {v0}, Landroid/net/NetworkAgent;->unregister()V

    .line 765
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;

    .line 769
    :cond_a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    if-eqz v0, :cond_1a

    .line 770
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/ip/IpClientManager;->shutdown()Z

    .line 771
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->-$$Nest$mawaitIpClientShutdown(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;)V

    .line 772
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    .line 775
    :cond_1a
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgentCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent$Callbacks;

    .line 776
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    .line 777
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;->NONE:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    .line 779
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {p0}, Landroid/net/LinkProperties;->clear()V

    return-void
.end method

.method private unregisterNetworkOfferAndStop()V
    .registers 4

    .line 817
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 818
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkProvider:Landroid/net/NetworkProvider;

    invoke-virtual {v2, v0}, Landroid/net/NetworkProvider;->unregisterNetworkOffer(Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    .line 819
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    .line 822
    :cond_c
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLocalNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    if-eqz v0, :cond_17

    .line 823
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkProvider:Landroid/net/NetworkProvider;

    invoke-virtual {v2, v0}, Landroid/net/NetworkProvider;->unregisterNetworkOffer(Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    .line 824
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLocalNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    .line 827
    :cond_17
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->stop()V

    .line 828
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mRequestTracker:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;->clear()V

    return-void
.end method


# virtual methods
.method public getPort()Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;
    .registers 1

    .line 556
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    return-object p0
.end method

.method public getTrackingReason()Ljava/util/EnumSet;
    .registers 1

    .line 561
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mTrackingReason:Ljava/util/EnumSet;

    return-object p0
.end method

.method public isRestricted()Z
    .registers 2

    .line 622
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method maybeRestart()V
    .registers 4

    .line 833
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    if-nez v0, :cond_5

    return-void

    .line 834
    :cond_5
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Restart IpClient on: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 837
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    .line 838
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->stop()V

    .line 843
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->start(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 848
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{ port: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", up: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkUp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", networkCapabilities: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", networkAgent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkAgent;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ipClient: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",linkProperties: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method updateInterface(Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V
    .registers 6

    .line 597
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateInterface, port: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mPort:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", ipConfig: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", old ipConfig: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", capabilities: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", old capabilities: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_3f

    .line 604
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    :cond_3f
    if-eqz p2, :cond_44

    .line 607
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->setCapabilities(Landroid/net/NetworkCapabilities;)V

    .line 613
    :cond_44
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mMode:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    sget-object p2, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;->GLOBAL:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$Mode;

    if-eq p1, p2, :cond_4b

    return-void

    .line 618
    :cond_4b
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->maybeRestart()V

    return-void
.end method

.method updateLinkState(Z)Z
    .registers 3

    .line 741
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkUp:Z

    if-ne v0, p1, :cond_6

    const/4 p0, 0x0

    return p0

    .line 744
    :cond_6
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->mLinkUp:Z

    if-nez p1, :cond_e

    .line 748
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->unregisterNetworkOfferAndStop()V

    goto :goto_14

    .line 751
    :cond_e
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->maybeRegisterLocalNetworkOffer()V

    .line 752
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->maybeRegisterOrUpdateNetworkOffer()V

    :goto_14
    const/4 p0, 0x1

    return p0
.end method
