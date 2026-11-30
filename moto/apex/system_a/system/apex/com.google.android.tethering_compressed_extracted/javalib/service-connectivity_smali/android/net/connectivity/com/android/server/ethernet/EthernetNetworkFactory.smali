.class public Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;
.super Ljava/lang/Object;
.source "EthernetNetworkFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$ConfigurationException;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "EthernetNetworkFactory"


# instance fields
.field private final mContext:Landroid/content/Context;

.field final mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private final mProvider:Landroid/net/NetworkProvider;

.field private final mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method public static synthetic $r8$lambda$M1RZ1TTCov_zYMtwt2zjXve-hx8(I)[Ljava/lang/String;
    .registers 1

    .line 167
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$NAXoqjhJLqbjXXi0CsK3wpeRcmU(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)I
    .registers 4

    .line 161
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->isRestricted()Z

    move-result v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->isRestricted()Z

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Boolean;->compare(ZZ)I

    move-result v0

    .line 162
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->getPort()Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    .line 163
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->getPort()Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    if-nez v0, :cond_23

    .line 164
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_23
    return v0
.end method

.method public static synthetic $r8$lambda$wyi-EPYrsIzSfytCGHoEiWOZ3mg(ZLandroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Z
    .registers 2

    .line 159
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->isRestricted()Z

    move-result p1

    if-eqz p1, :cond_b

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$zy78QR4gaYGowcTTuwEyHxX8jrM(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Ljava/lang/String;
    .registers 1

    .line 166
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->getPort()Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
    .registers 6

    .line 121
    new-instance v0, Landroid/net/NetworkProvider;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    sget-object v2, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->TAG:Ljava/lang/String;

    invoke-direct {v0, p2, v1, v2}, Landroid/net/NetworkProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, v0, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;-><init>(Landroid/os/Handler;Landroid/content/Context;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Handler;Landroid/content/Context;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;)V
    .registers 6

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    .line 128
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mHandler:Landroid/os/Handler;

    .line 129
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mContext:Landroid/content/Context;

    .line 130
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mProvider:Landroid/net/NetworkProvider;

    .line 131
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

    return-void
.end method


# virtual methods
.method public addInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Ljava/util/EnumSet;)V
    .registers 15

    .line 173
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 174
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/MacAddress;->toString()Ljava/lang/String;

    .line 176
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 177
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Interface with name "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " already exists."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 181
    :cond_2c
    new-instance v1, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v1, p3}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    new-instance p3, Landroid/net/EthernetNetworkSpecifier;

    invoke-direct {p3, v0}, Landroid/net/EthernetNetworkSpecifier;-><init>(Ljava/lang/String;)V

    .line 182
    invoke-virtual {v1, p3}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p3

    .line 183
    invoke-virtual {p3}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v7

    .line 186
    sget-object p3, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addInterface, iface: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", capabilities: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mHandler:Landroid/os/Handler;

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mContext:Landroid/content/Context;

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mProvider:Landroid/net/NetworkProvider;

    iget-object v9, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;

    move-object v2, p1

    move-object v6, p2

    move-object v3, p4

    invoke-direct/range {v1 .. v9}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Ljava/util/EnumSet;Landroid/os/Handler;Landroid/content/Context;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$Dependencies;)V

    .line 191
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method dump(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 860
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 861
    const-string p1, "Tracking interfaces:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 862
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 863
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 864
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    .line 865
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 866
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 867
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmIpClient(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/android/net/ip/IpClientManager;

    move-result-object p3

    if-nez p3, :cond_56

    .line 868
    const-string p3, "IpClient is null"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 870
    :cond_56
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    goto :goto_1d

    .line 872
    :cond_5a
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    return-void
.end method

.method public getEthernetPorts()Ljava/util/List;
    .registers 3

    .line 145
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 146
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    .line 147
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->getPort()Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_29
    return-object v0
.end method

.method protected getHwAddress(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 273
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 277
    :cond_8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    .line 278
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->getPort()Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getMacAddress()Landroid/net/MacAddress;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/MacAddress;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getInterfaceState(Ljava/lang/String;)I
    .registers 2

    .line 196
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 199
    :cond_c
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmLinkUp(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)Z

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x2

    return p0
.end method

.method public getInterfacesSorted(Z)[Ljava/lang/String;
    .registers 3

    .line 157
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    .line 158
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$$ExternalSyntheticLambda0;-><init>(Z)V

    .line 159
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$$ExternalSyntheticLambda1;-><init>()V

    .line 160
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$$ExternalSyntheticLambda2;-><init>()V

    .line 166
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$$ExternalSyntheticLambda3;-><init>()V

    .line 167
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public getTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;
    .registers 2

    .line 265
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    if-nez p0, :cond_11

    .line 266
    const-class p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-static {p0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0

    .line 267
    :cond_11
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->getTrackingReason()Ljava/util/EnumSet;

    move-result-object p0

    return-object p0
.end method

.method public hasInterface(Ljava/lang/String;)Z
    .registers 2

    .line 260
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public register()V
    .registers 3

    .line 138
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mProvider:Landroid/net/NetworkProvider;

    invoke-virtual {v0, p0}, Landroid/net/ConnectivityManager;->registerNetworkProvider(Landroid/net/NetworkProvider;)I

    return-void
.end method

.method public removeInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V
    .registers 2

    .line 233
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    if-nez p0, :cond_f

    return-void

    .line 235
    :cond_f
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$munregisterNetworkOfferAndStop(Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;)V

    return-void
.end method

.method protected updateInterface(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V
    .registers 5

    .line 221
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 225
    :cond_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    .line 226
    invoke-virtual {v0, p2, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->updateInterface(Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V

    .line 227
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public updateInterfaceLinkState(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Z)Z
    .registers 6

    .line 240
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    .line 241
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 246
    :cond_c
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateInterfaceLinkState, iface: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", up: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;

    .line 250
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState;->updateLinkState(Z)Z

    move-result p0

    return p0
.end method
