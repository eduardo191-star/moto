.class public Lcom/android/server/wifi/util/NetdWrapper;
.super Ljava/lang/Object;
.source "NetdWrapper.java"


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mNetdService:Lcom/android/wifi/x/android/net/INetd;

.field private final mNetdUnsolicitedEventListener:Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;

.field private final mObservers:Ljava/util/Set;


# direct methods
.method public static synthetic $r8$lambda$9dsUQp1q_fzgAt5r_BvuLwr0sUg(Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->lambda$registerObserver$0(Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WwUeYy_IFQxm-mL7u3hN1CIHB0g(Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->lambda$unregisterObserver$1(Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/util/NetdWrapper;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyInterfaceAdded(Lcom/android/server/wifi/util/NetdWrapper;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->notifyInterfaceAdded(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyInterfaceLinkStateChanged(Lcom/android/server/wifi/util/NetdWrapper;Ljava/lang/String;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/util/NetdWrapper;->notifyInterfaceLinkStateChanged(Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyInterfaceStatusChanged(Lcom/android/server/wifi/util/NetdWrapper;Ljava/lang/String;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/util/NetdWrapper;->notifyInterfaceStatusChanged(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 5

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mObservers:Ljava/util/Set;

    .line 161
    const-string v0, "netd"

    .line 162
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/IBinder;

    .line 161
    invoke-static {p1}, Lcom/android/wifi/x/android/net/INetd$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/net/INetd;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/NetdWrapper;->mNetdService:Lcom/android/wifi/x/android/net/INetd;

    .line 163
    new-instance v0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;-><init>(Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/util/NetdWrapper-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mNetdUnsolicitedEventListener:Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;

    .line 164
    iput-object p2, p0, Lcom/android/server/wifi/util/NetdWrapper;->mHandler:Landroid/os/Handler;

    .line 167
    :try_start_22
    invoke-interface {p1, v0}, Lcom/android/wifi/x/android/net/INetd;->registerUnsolicitedEventListener(Lcom/android/wifi/x/android/net/INetdUnsolicitedEventListener;)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_25} :catch_26
    .catch Landroid/os/ServiceSpecificException; {:try_start_22 .. :try_end_25} :catch_26

    return-void

    :catch_26
    move-exception p0

    .line 169
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to set Netd unsolicited event listener "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NetdWrapper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static fromStableParcel(Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;)Lcom/android/wifi/x/android/net/InterfaceConfiguration;
    .registers 5

    .line 307
    new-instance v0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;-><init>()V

    .line 308
    iget-object v1, p0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;->hwAddr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->setHardwareAddress(Ljava/lang/String;)V

    .line 310
    iget-object v1, p0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;->ipv4Addr:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    .line 311
    new-instance v2, Landroid/net/LinkAddress;

    iget v3, p0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;->prefixLength:I

    invoke-direct {v2, v1, v3}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->setLinkAddress(Landroid/net/LinkAddress;)V

    .line 312
    iget-object p0, p0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;->flags:[Ljava/lang/String;

    array-length v1, p0

    const/4 v2, 0x0

    :goto_1e
    if-ge v2, v1, :cond_28

    aget-object v3, p0, v2

    .line 313
    invoke-virtual {v0, v3}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->setFlag(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :cond_28
    return-object v0
.end method

.method private getInterfaceConfig(Ljava/lang/String;)Lcom/android/wifi/x/android/net/InterfaceConfiguration;
    .registers 3

    .line 321
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mNetdService:Lcom/android/wifi/x/android/net/INetd;

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/net/INetd;->interfaceGetCfg(Ljava/lang/String;)Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;

    move-result-object p0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_14
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_6} :catch_14

    .line 327
    :try_start_6
    invoke-static {p0}, Lcom/android/server/wifi/util/NetdWrapper;->fromStableParcel(Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;)Lcom/android/wifi/x/android/net/InterfaceConfiguration;

    move-result-object p0
    :try_end_a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_a} :catch_b

    return-object p0

    :catch_b
    move-exception p0

    .line 330
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid InterfaceConfigurationParcel"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_14
    move-exception p0

    .line 323
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private isAtLeast25Q4()Z
    .registers 2

    .line 520
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result p0

    const v0, 0x36ee80

    if-le p0, v0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$registerObserver$0(Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V
    .registers 2

    .line 363
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mObservers:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private synthetic lambda$unregisterObserver$1(Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V
    .registers 2

    .line 370
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mObservers:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method private modifyInterfaceInNetwork(ZILjava/lang/String;)V
    .registers 4

    .line 178
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mNetdService:Lcom/android/wifi/x/android/net/INetd;

    if-eqz p1, :cond_8

    .line 176
    :try_start_4
    invoke-interface {p0, p2, p3}, Lcom/android/wifi/x/android/net/INetd;->networkAddInterface(ILjava/lang/String;)V

    return-void

    .line 178
    :cond_8
    invoke-interface {p0, p2, p3}, Lcom/android/wifi/x/android/net/INetd;->networkRemoveInterface(ILjava/lang/String;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_b} :catch_c
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 181
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private modifyRoute(ZILandroid/net/RouteInfo;)V
    .registers 8

    .line 186
    new-instance v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/RouteInfoParcel;-><init>()V

    .line 187
    invoke-virtual {p3}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->destination:Ljava/lang/String;

    .line 188
    invoke-virtual {p3}, Landroid/net/RouteInfo;->getInterface()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->ifName:Ljava/lang/String;

    .line 190
    invoke-virtual {p3}, Landroid/net/RouteInfo;->getType()I

    move-result v1

    const/4 v2, 0x1

    const-string v3, ""

    if-eq v1, v2, :cond_32

    const/4 p3, 0x7

    if-eq v1, p3, :cond_2d

    const/16 p3, 0x9

    if-eq v1, p3, :cond_28

    .line 205
    iput-object v3, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->nextHop:Ljava/lang/String;

    goto :goto_45

    .line 202
    :cond_28
    const-string p3, "throw"

    iput-object p3, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->nextHop:Ljava/lang/String;

    goto :goto_45

    .line 199
    :cond_2d
    const-string p3, "unreachable"

    iput-object p3, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->nextHop:Ljava/lang/String;

    goto :goto_45

    .line 192
    :cond_32
    invoke-virtual {p3}, Landroid/net/RouteInfo;->hasGateway()Z

    move-result v1

    if-eqz v1, :cond_43

    .line 193
    invoke-virtual {p3}, Landroid/net/RouteInfo;->getGateway()Ljava/net/InetAddress;

    move-result-object p3

    invoke-virtual {p3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p3

    iput-object p3, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->nextHop:Ljava/lang/String;

    goto :goto_45

    .line 195
    :cond_43
    iput-object v3, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->nextHop:Ljava/lang/String;

    :goto_45
    if-eqz p1, :cond_5d

    .line 210
    :try_start_47
    invoke-direct {p0}, Lcom/android/server/wifi/util/NetdWrapper;->isAtLeast25Q4()Z

    move-result p1
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_4b} :catch_73
    .catch Landroid/os/ServiceSpecificException; {:try_start_47 .. :try_end_4b} :catch_73

    .line 211
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mNetdService:Lcom/android/wifi/x/android/net/INetd;

    if-eqz p1, :cond_53

    .line 210
    :try_start_4f
    invoke-interface {p0, p2, v0}, Lcom/android/wifi/x/android/net/INetd;->networkAddRouteParcel(ILcom/android/wifi/x/android/net/RouteInfoParcel;)V

    return-void

    .line 211
    :cond_53
    iget-object p1, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->ifName:Ljava/lang/String;

    iget-object p3, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->destination:Ljava/lang/String;

    iget-object v0, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->nextHop:Ljava/lang/String;

    invoke-interface {p0, p2, p1, p3, v0}, Lcom/android/wifi/x/android/net/INetd;->networkAddRoute(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 213
    :cond_5d
    invoke-direct {p0}, Lcom/android/server/wifi/util/NetdWrapper;->isAtLeast25Q4()Z

    move-result p1
    :try_end_61
    .catch Landroid/os/RemoteException; {:try_start_4f .. :try_end_61} :catch_73
    .catch Landroid/os/ServiceSpecificException; {:try_start_4f .. :try_end_61} :catch_73

    .line 214
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mNetdService:Lcom/android/wifi/x/android/net/INetd;

    if-eqz p1, :cond_69

    .line 213
    :try_start_65
    invoke-interface {p0, p2, v0}, Lcom/android/wifi/x/android/net/INetd;->networkRemoveRouteParcel(ILcom/android/wifi/x/android/net/RouteInfoParcel;)V

    return-void

    .line 214
    :cond_69
    iget-object p1, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->ifName:Ljava/lang/String;

    iget-object p3, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->destination:Ljava/lang/String;

    iget-object v0, v0, Lcom/android/wifi/x/android/net/RouteInfoParcel;->nextHop:Ljava/lang/String;

    invoke-interface {p0, p2, p1, p3, v0}, Lcom/android/wifi/x/android/net/INetd;->networkRemoveRoute(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_72
    .catch Landroid/os/RemoteException; {:try_start_65 .. :try_end_72} :catch_73
    .catch Landroid/os/ServiceSpecificException; {:try_start_65 .. :try_end_72} :catch_73

    return-void

    :catch_73
    move-exception p0

    .line 218
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private notifyInterfaceAdded(Ljava/lang/String;)V
    .registers 4

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetdWrapper interface add, iface= "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetdWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mObservers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;

    .line 495
    invoke-interface {v0, p1}, Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;->interfaceAdded(Ljava/lang/String;)V

    goto :goto_19

    :cond_29
    return-void
.end method

.method private notifyInterfaceLinkStateChanged(Ljava/lang/String;Z)V
    .registers 4

    .line 513
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mObservers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;

    .line 514
    invoke-interface {v0, p1, p2}, Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;->interfaceLinkStateChanged(Ljava/lang/String;Z)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private notifyInterfaceStatusChanged(Ljava/lang/String;Z)V
    .registers 4

    .line 503
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mObservers:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;

    .line 504
    invoke-interface {v0, p1, p2}, Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;->interfaceStatusChanged(Ljava/lang/String;Z)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private setInterfaceConfig(Ljava/lang/String;Lcom/android/wifi/x/android/net/InterfaceConfiguration;)V
    .registers 4

    .line 335
    invoke-virtual {p2}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->getLinkAddress()Landroid/net/LinkAddress;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 336
    invoke-virtual {v0}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 339
    invoke-static {p2, p1}, Lcom/android/server/wifi/util/NetdWrapper;->toStableParcel(Lcom/android/wifi/x/android/net/InterfaceConfiguration;Ljava/lang/String;)Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;

    move-result-object p1

    .line 342
    :try_start_10
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mNetdService:Lcom/android/wifi/x/android/net/INetd;

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/net/INetd;->interfaceSetCfg(Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_16
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    .line 344
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 337
    :cond_1d
    const-string p0, "Null LinkAddress given"

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private static toStableParcel(Lcom/android/wifi/x/android/net/InterfaceConfiguration;Ljava/lang/String;)Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;
    .registers 4

    .line 284
    new-instance v0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;-><init>()V

    .line 285
    iput-object p1, v0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;->ifName:Ljava/lang/String;

    .line 286
    invoke-virtual {p0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->getHardwareAddress()Ljava/lang/String;

    move-result-object p1

    .line 287
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_14

    .line 288
    iput-object p1, v0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;->hwAddr:Ljava/lang/String;

    goto :goto_18

    .line 290
    :cond_14
    const-string p1, ""

    iput-object p1, v0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;->hwAddr:Ljava/lang/String;

    .line 292
    :goto_18
    invoke-virtual {p0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->getLinkAddress()Landroid/net/LinkAddress;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;->ipv4Addr:Ljava/lang/String;

    .line 293
    invoke-virtual {p0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->getLinkAddress()Landroid/net/LinkAddress;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result p1

    iput p1, v0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;->prefixLength:I

    .line 294
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 295
    invoke-virtual {p0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->getFlags()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 296
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    :cond_4d
    const/4 p0, 0x0

    .line 298
    new-array p0, p0, [Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    iput-object p0, v0, Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;->flags:[Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public addInterfaceToLocalNetwork(Ljava/lang/String;Ljava/util/List;)V
    .registers 7

    const/4 v0, 0x1

    const/16 v1, 0x63

    .line 226
    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/wifi/util/NetdWrapper;->modifyInterfaceInNetwork(ZILjava/lang/String;)V

    .line 228
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_a
    :goto_a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/RouteInfo;

    .line 229
    invoke-virtual {v2}, Landroid/net/RouteInfo;->isDefaultRoute()Z

    move-result v3

    if-nez v3, :cond_a

    .line 230
    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/util/NetdWrapper;->modifyRoute(ZILandroid/net/RouteInfo;)V

    goto :goto_a

    .line 235
    :cond_20
    new-instance p2, Landroid/net/RouteInfo;

    new-instance v2, Landroid/net/IpPrefix;

    const-string v3, "fe80::/64"

    invoke-direct {v2, v3}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-direct {p2, v2, v3, p1, v0}, Landroid/net/RouteInfo;-><init>(Landroid/net/IpPrefix;Ljava/net/InetAddress;Ljava/lang/String;I)V

    invoke-direct {p0, v0, v1, p2}, Lcom/android/server/wifi/util/NetdWrapper;->modifyRoute(ZILandroid/net/RouteInfo;)V

    return-void
.end method

.method public clearInterfaceAddresses(Ljava/lang/String;)V
    .registers 2

    .line 251
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mNetdService:Lcom/android/wifi/x/android/net/INetd;

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/net/INetd;->interfaceClearAddrs(Ljava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 253
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public enableIpv6(Ljava/lang/String;)V
    .registers 3

    .line 262
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mNetdService:Lcom/android/wifi/x/android/net/INetd;

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Lcom/android/wifi/x/android/net/INetd;->interfaceSetEnableIPv6(Ljava/lang/String;Z)V
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception p0

    .line 264
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public isInterfaceUp(Ljava/lang/String;)Z
    .registers 2

    .line 395
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->getInterfaceConfig(Ljava/lang/String;)Lcom/android/wifi/x/android/net/InterfaceConfiguration;

    move-result-object p0

    .line 396
    invoke-virtual {p0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->isUp()Z

    move-result p0

    return p0
.end method

.method public registerObserver(Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V
    .registers 4

    .line 363
    iget-object v0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/util/NetdWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/util/NetdWrapper$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public removeInterfaceFromLocalNetwork(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0x63

    .line 243
    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/wifi/util/NetdWrapper;->modifyInterfaceInNetwork(ZILjava/lang/String;)V

    return-void
.end method

.method public setInterfaceDown(Ljava/lang/String;)V
    .registers 3

    .line 377
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->getInterfaceConfig(Ljava/lang/String;)Lcom/android/wifi/x/android/net/InterfaceConfiguration;

    move-result-object v0

    .line 378
    invoke-virtual {v0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->setInterfaceDown()V

    .line 379
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/NetdWrapper;->setInterfaceConfig(Ljava/lang/String;Lcom/android/wifi/x/android/net/InterfaceConfiguration;)V

    return-void
.end method

.method public setInterfaceUp(Ljava/lang/String;)V
    .registers 3

    .line 386
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->getInterfaceConfig(Ljava/lang/String;)Lcom/android/wifi/x/android/net/InterfaceConfiguration;

    move-result-object v0

    .line 387
    invoke-virtual {v0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->setInterfaceUp()V

    .line 388
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/NetdWrapper;->setInterfaceConfig(Ljava/lang/String;Lcom/android/wifi/x/android/net/InterfaceConfiguration;)V

    return-void
.end method

.method public unregisterObserver(Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V
    .registers 4

    .line 370
    iget-object v0, p0, Lcom/android/server/wifi/util/NetdWrapper;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/util/NetdWrapper$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/util/NetdWrapper$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
