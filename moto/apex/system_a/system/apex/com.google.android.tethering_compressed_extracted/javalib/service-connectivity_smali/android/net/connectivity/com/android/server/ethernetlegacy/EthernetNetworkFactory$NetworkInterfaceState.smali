.class Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;
.super Ljava/lang/Object;
.source "EthernetNetworkFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NetworkInterfaceState"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;,
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkOfferCallback;
    }
.end annotation


# static fields
.field private static sTcpBufferSizes:Ljava/lang/String;

.field private static final sTransports:Landroid/util/SparseArray;


# instance fields
.field private mCapabilities:Landroid/net/NetworkCapabilities;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private final mHwAddress:Ljava/lang/String;

.field private volatile mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

.field private mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

.field private mIpConfig:Landroid/net/IpConfiguration;

.field private mLegacyType:I

.field private mLinkProperties:Landroid/net/LinkProperties;

.field private mLinkUp:Z

.field private mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

.field private mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

.field private final mNetworkProvider:Landroid/net/NetworkProvider;

.field private final mRequestIds:Ljava/util/Set;

.field final name:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$LanQnQ1pvKZOdBoCuFRjxHX9nnc(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->lambda$registerNetworkOffer$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHwAddress(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mHwAddress:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpClient(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/android/net/ip/IpClientManager;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpClientCallback(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLinkUp(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkUp:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkOfferCallback(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/NetworkProvider$NetworkOfferCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequestIds(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mRequestIds:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIpClient(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/android/net/ip/IpClientManager;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleOnLinkPropertiesChange(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->handleOnLinkPropertiesChange(Landroid/net/LinkProperties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleOnProvisioningFailure(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->handleOnProvisioningFailure()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleOnProvisioningSuccess(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->handleOnProvisioningSuccess(Landroid/net/LinkProperties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleOnReachabilityLost(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->handleOnReachabilityLost(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstart(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->start()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstop(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->stop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$munregisterNetworkOfferAndStop(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->unregisterNetworkOfferAndStop()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 281
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->sTransports:Landroid/util/SparseArray;

    const/16 v1, 0x9

    .line 284
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    .line 283
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x7

    .line 286
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    .line 285
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x1

    .line 287
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x0

    .line 289
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 288
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, -0x1

    .line 290
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v2, 0x5

    .line 291
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;Landroid/content/Context;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;)V
    .registers 10

    .line 400
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 265
    new-instance v0, Landroid/net/LinkProperties;

    invoke-direct {v0}, Landroid/net/LinkProperties;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    .line 266
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mRequestIds:Ljava/util/Set;

    .line 401
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    .line 402
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p5

    check-cast p1, Landroid/net/IpConfiguration;

    iput-object p5, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    .line 403
    invoke-static {p6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p6

    check-cast p1, Landroid/net/NetworkCapabilities;

    iput-object p6, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    .line 404
    invoke-static {p6}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->getLegacyType(Landroid/net/NetworkCapabilities;)I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLegacyType:I

    .line 405
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mHandler:Landroid/os/Handler;

    .line 406
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mContext:Landroid/content/Context;

    .line 407
    iput-object p7, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkProvider:Landroid/net/NetworkProvider;

    .line 408
    iput-object p8, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

    .line 409
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mHwAddress:Ljava/lang/String;

    return-void
.end method

.method private static createProvisioningConfiguration(Landroid/net/IpConfiguration;)Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;
    .registers 3

    .line 631
    invoke-virtual {p0}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v0

    sget-object v1, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    if-ne v0, v1, :cond_1a

    .line 632
    new-instance v0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;-><init>()V

    .line 633
    invoke-virtual {p0}, Landroid/net/IpConfiguration;->getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->withStaticConfiguration(Landroid/net/StaticIpConfiguration;)Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p0

    .line 634
    invoke-virtual {p0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->build()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    move-result-object p0

    return-object p0

    .line 636
    :cond_1a
    new-instance p0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;-><init>()V

    const/4 v0, 0x0

    .line 637
    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->withProvisioningTimeoutMs(I)Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;

    move-result-object p0

    .line 638
    invoke-virtual {p0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->build()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private static getLegacyType(I)I
    .registers 3

    .line 417
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->sTransports:Landroid/util/SparseArray;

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

    .line 421
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object p0

    .line 422
    array-length v0, p0

    if-lez v0, :cond_f

    const/4 v0, 0x0

    .line 423
    aget p0, p0, v0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->getLegacyType(I)I

    move-result p0

    return p0

    .line 427
    :cond_f
    new-instance p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$ConfigurationException;

    const-string v0, "Network Capabilities do not have an associated transport type."

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$ConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static getNetworkScore()Landroid/net/NetworkScore;
    .registers 1

    .line 432
    new-instance v0, Landroid/net/NetworkScore$Builder;

    invoke-direct {v0}, Landroid/net/NetworkScore$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/net/NetworkScore$Builder;->build()Landroid/net/NetworkScore;

    move-result-object v0

    return-object v0
.end method

.method private handleOnLinkPropertiesChange(Landroid/net/LinkProperties;)V
    .registers 2

    .line 546
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    .line 547
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    if-eqz p0, :cond_9

    .line 548
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;->sendLinkPropertiesImpl(Landroid/net/LinkProperties;)V

    :cond_9
    return-void
.end method

.method private handleOnProvisioningFailure()V
    .registers 3

    .line 537
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;->getNetworkInterfaceByName(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;

    move-result-object v0

    if-nez v0, :cond_25

    .line 538
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is no longer available."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 542
    :cond_25
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->maybeRestart()V

    return-void
.end method

.method private handleOnProvisioningSuccess(Landroid/net/LinkProperties;)V
    .registers 10

    .line 500
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    if-eqz v0, :cond_11

    .line 501
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Already have a NetworkAgent - aborting new request"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->stop()V

    return-void

    .line 505
    :cond_11
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    .line 508
    new-instance p1, Landroid/net/NetworkAgentConfig$Builder;

    invoke-direct {p1}, Landroid/net/NetworkAgentConfig$Builder;-><init>()V

    iget v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLegacyType:I

    .line 509
    invoke-virtual {p1, v0}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyType(I)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    const-string v0, "Ethernet"

    .line 510
    invoke-virtual {p1, v0}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyTypeName(Ljava/lang/String;)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mHwAddress:Ljava/lang/String;

    .line 511
    invoke-virtual {p1, v0}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyExtraInfo(Ljava/lang/String;)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object p1

    .line 512
    invoke-virtual {p1}, Landroid/net/NetworkAgentConfig$Builder;->build()Landroid/net/NetworkAgentConfig;

    move-result-object v5

    .line 513
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mContext:Landroid/content/Context;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkProvider:Landroid/net/NetworkProvider;

    new-instance v7, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$1;

    invoke-direct {v7, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$1;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)V

    invoke-virtual/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;->makeEthernetNetworkAgent(Landroid/content/Context;Landroid/os/Looper;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent$Callbacks;)Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    .line 529
    invoke-virtual {p1}, Landroid/net/NetworkAgent;->register()Landroid/net/Network;

    .line 530
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    invoke-virtual {p0}, Landroid/net/NetworkAgent;->markConnected()V

    return-void
.end method

.method private handleOnReachabilityLost(Ljava/lang/String;)V
    .registers 5

    .line 553
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleOnReachabilityLost "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-virtual {p1}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object p1

    sget-object v0, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    if-ne p1, v0, :cond_20

    return-void

    .line 567
    :cond_20
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->maybeRestart()V

    return-void
.end method

.method private synthetic lambda$registerNetworkOffer$0(Ljava/lang/Runnable;)V
    .registers 2

    .line 616
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private registerNetworkOffer()V
    .registers 5

    .line 612
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    if-nez v0, :cond_c

    .line 613
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkOfferCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetNetworkOfferCallback;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    .line 615
    :cond_c
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkProvider:Landroid/net/NetworkProvider;

    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->getNetworkScore()Landroid/net/NetworkScore;

    move-result-object v1

    new-instance v2, Landroid/net/NetworkCapabilities;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    invoke-direct {v2, v3}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    new-instance v3, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/net/NetworkProvider;->registerNetworkOffer(Landroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Ljava/util/concurrent/Executor;Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    return-void
.end method

.method private setCapabilities(Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 436
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0, p1}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    .line 437
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->getLegacyType(Landroid/net/NetworkCapabilities;)I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLegacyType:I

    .line 439
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkUp:Z

    if-eqz p1, :cond_14

    .line 442
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->registerNetworkOffer()V

    :cond_14
    return-void
.end method

.method private start()V
    .registers 5

    .line 472
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    if-eqz v0, :cond_e

    .line 473
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string v0, "IpClient already started"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 477
    :cond_e
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Starting Ethernet IpClient(%s)"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    .line 481
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mContext:Landroid/content/Context;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;->makeIpClient(Landroid/content/Context;Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IpClientCallbacks;)V

    .line 482
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->-$$Nest$mawaitIpClientStart(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;)V

    .line 484
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-virtual {v0}, Landroid/net/IpConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v0

    sget-object v1, Landroid/net/IpConfiguration$ProxySettings;->STATIC:Landroid/net/IpConfiguration$ProxySettings;

    if-eq v0, v1, :cond_4b

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    .line 485
    invoke-virtual {v0}, Landroid/net/IpConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v0

    sget-object v1, Landroid/net/IpConfiguration$ProxySettings;->PAC:Landroid/net/IpConfiguration$ProxySettings;

    if-ne v0, v1, :cond_56

    .line 486
    :cond_4b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-virtual {v1}, Landroid/net/IpConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/net/ip/IpClientManager;->setHttpProxy(Landroid/net/ProxyInfo;)Z

    .line 489
    :cond_56
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->sTcpBufferSizes:Ljava/lang/String;

    if-nez v0, :cond_64

    .line 490
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;->getTcpBufferSizesFromResource(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->sTcpBufferSizes:Ljava/lang/String;

    .line 492
    :cond_64
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->sTcpBufferSizes:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_73

    .line 493
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->sTcpBufferSizes:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/net/ip/IpClientManager;->setTcpBufferSizes(Ljava/lang/String;)Z

    .line 496
    :cond_73
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->createProvisioningConfiguration(Landroid/net/IpConfiguration;)Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/net/ip/IpClientManager;->startProvisioning(Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;)Z

    return-void
.end method

.method private stop()V
    .registers 3

    .line 592
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 593
    invoke-virtual {v0}, Landroid/net/NetworkAgent;->unregister()V

    .line 594
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    .line 598
    :cond_a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    if-eqz v0, :cond_1a

    .line 599
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/ip/IpClientManager;->shutdown()Z

    .line 600
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;->-$$Nest$mawaitIpClientShutdown(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;)V

    .line 601
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    .line 604
    :cond_1a
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClientCallback:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState$EthernetIpClientCallback;

    .line 606
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {p0}, Landroid/net/LinkProperties;->clear()V

    return-void
.end method

.method private unregisterNetworkOfferAndStop()V
    .registers 3

    .line 621
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkProvider:Landroid/net/NetworkProvider;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    invoke-virtual {v0, v1}, Landroid/net/NetworkProvider;->unregisterNetworkOffer(Landroid/net/NetworkProvider$NetworkOfferCallback;)V

    const/4 v0, 0x0

    .line 624
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkOfferCallback:Landroid/net/NetworkProvider$NetworkOfferCallback;

    .line 625
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->stop()V

    .line 626
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mRequestIds:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method


# virtual methods
.method isRestricted()Z
    .registers 2

    .line 468
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method maybeRestart()V
    .registers 3

    .line 642
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    if-nez v0, :cond_18

    .line 647
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "maybeRestart() called on stopped interface %s"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 650
    :cond_18
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "restart IpClient"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 651
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->stop()V

    .line 652
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->start()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 657
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{ iface: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", up: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkUp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", hwAddress: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mHwAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", networkCapabilities: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", networkAgent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mNetworkAgent:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkAgent;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ipClient: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpClient:Landroid/net/connectivity/android/net/ip/IpClientManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",linkProperties: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method updateInterface(Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V
    .registers 6

    .line 449
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateInterface, iface: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", ipConfig: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", old ipConfig: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", capabilities: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", old capabilities: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_3f

    .line 456
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mIpConfig:Landroid/net/IpConfiguration;

    :cond_3f
    if-eqz p2, :cond_44

    .line 459
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->setCapabilities(Landroid/net/NetworkCapabilities;)V

    .line 464
    :cond_44
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->maybeRestart()V

    return-void
.end method

.method updateLinkState(Z)Z
    .registers 3

    .line 572
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkUp:Z

    if-ne v0, p1, :cond_6

    const/4 p0, 0x0

    return p0

    .line 575
    :cond_6
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->mLinkUp:Z

    if-nez p1, :cond_e

    .line 579
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->unregisterNetworkOfferAndStop()V

    goto :goto_11

    .line 582
    :cond_e
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->registerNetworkOffer()V

    :goto_11
    const/4 p0, 0x1

    return p0
.end method
