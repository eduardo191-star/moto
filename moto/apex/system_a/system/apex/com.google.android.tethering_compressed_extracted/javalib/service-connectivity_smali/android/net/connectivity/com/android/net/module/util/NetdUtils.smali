.class public abstract Landroid/net/connectivity/com/android/net/module/util/NetdUtils;
.super Ljava/lang/Object;
.source "NetdUtils.java"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private static findNextHop(Landroid/net/RouteInfo;)Ljava/lang/String;
    .registers 4

    .line 211
    invoke-virtual {p0}, Landroid/net/RouteInfo;->getType()I

    move-result v0

    const/4 v1, 0x1

    const-string v2, ""

    if-eq v0, v1, :cond_17

    const/4 p0, 0x7

    if-eq v0, p0, :cond_14

    const/16 p0, 0x9

    if-eq v0, p0, :cond_11

    return-object v2

    .line 223
    :cond_11
    const-string p0, "throw"

    return-object p0

    .line 220
    :cond_14
    const-string p0, "unreachable"

    return-object p0

    .line 213
    :cond_17
    invoke-virtual {p0}, Landroid/net/RouteInfo;->hasGateway()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 214
    invoke-virtual {p0}, Landroid/net/RouteInfo;->getGateway()Ljava/net/InetAddress;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_26
    return-object v2
.end method

.method public static getInterfaceConfigParcel(Landroid/net/connectivity/android/net/INetd;Ljava/lang/String;)Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;
    .registers 2

    .line 65
    :try_start_0
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/INetd;->interfaceGetCfg(Ljava/lang/String;)Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;

    move-result-object p0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    .line 67
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static hasFlag(Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;Ljava/lang/String;)Z
    .registers 3

    .line 85
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->validateFlag(Ljava/lang/String;)V

    .line 86
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->flags:[Ljava/lang/String;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 87
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected static removeAndAddFlags([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 8

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 97
    :try_start_5
    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->validateFlag(Ljava/lang/String;)V

    .line 98
    array-length v1, p0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_21

    aget-object v3, p0, v2

    .line 101
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    invoke-virtual {p2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    goto :goto_1e

    .line 102
    :cond_1b
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1e
    :goto_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 104
    :cond_21
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;
    :try_end_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_30} :catch_31

    return-object p0

    :catch_31
    move-exception p0

    .line 107
    const-string p1, "Invalid InterfaceConfigurationParcel"

    invoke-static {p1, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static setInterfaceConfig(Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;)V
    .registers 2

    .line 116
    :try_start_0
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/INetd;->interfaceSetCfg(Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 118
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static setInterfaceUp(Landroid/net/connectivity/android/net/INetd;Ljava/lang/String;)V
    .registers 5

    .line 126
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->getInterfaceConfigParcel(Landroid/net/connectivity/android/net/INetd;Ljava/lang/String;)Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;

    move-result-object p1

    .line 127
    iget-object v0, p1, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->flags:[Ljava/lang/String;

    const-string v1, "down"

    const-string v2, "up"

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->removeAndAddFlags([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->flags:[Ljava/lang/String;

    .line 129
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->setInterfaceConfig(Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;)V

    return-void
.end method

.method public static toRouteInfoParcel(Landroid/net/RouteInfo;)Landroid/net/connectivity/android/net/RouteInfoParcel;
    .registers 3

    .line 267
    new-instance v0, Landroid/net/connectivity/android/net/RouteInfoParcel;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/RouteInfoParcel;-><init>()V

    .line 268
    invoke-virtual {p0}, Landroid/net/RouteInfo;->getInterface()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/connectivity/android/net/RouteInfoParcel;->ifName:Ljava/lang/String;

    .line 269
    invoke-virtual {p0}, Landroid/net/RouteInfo;->getDestination()Landroid/net/IpPrefix;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/connectivity/android/net/RouteInfoParcel;->destination:Ljava/lang/String;

    .line 270
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->findNextHop(Landroid/net/RouteInfo;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/connectivity/android/net/RouteInfoParcel;->nextHop:Ljava/lang/String;

    .line 271
    invoke-virtual {p0}, Landroid/net/RouteInfo;->getMtu()I

    move-result p0

    iput p0, v0, Landroid/net/connectivity/android/net/RouteInfoParcel;->mtu:I

    return-object v0
.end method

.method private static validateFlag(Ljava/lang/String;)V
    .registers 2

    const/16 v0, 0x20

    .line 72
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_9

    return-void

    .line 73
    :cond_9
    const-string v0, "flag contains space: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
