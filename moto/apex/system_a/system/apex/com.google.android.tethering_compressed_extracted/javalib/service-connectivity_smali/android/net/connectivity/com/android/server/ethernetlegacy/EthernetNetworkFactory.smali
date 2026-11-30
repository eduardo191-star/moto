.class public Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;
.super Ljava/lang/Object;
.source "EthernetNetworkFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;,
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;,
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$ConfigurationException;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "EthernetNetworkFactory"


# instance fields
.field private final mContext:Landroid/content/Context;

.field final mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private final mProvider:Landroid/net/NetworkProvider;

.field private final mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method public static synthetic $r8$lambda$GzrJqbpxHZtzyRRhUKc-mGilmp0(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Ljava/lang/String;
    .registers 1

    .line 142
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$VGltBmg7IBerzJujzAme2Dm3fv0(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)I
    .registers 4

    .line 139
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->isRestricted()Z

    move-result v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->isRestricted()Z

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Boolean;->compare(ZZ)I

    move-result v0

    if-nez v0, :cond_17

    .line 140
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_17
    return v0
.end method

.method public static synthetic $r8$lambda$kAWJgv2wTePEeyjzufxGr1R_lO4(I)[Ljava/lang/String;
    .registers 1

    .line 143
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$oEmuuF-s5IhdOHMCUpcPWiYrvck(ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Z
    .registers 2

    .line 137
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->isRestricted()Z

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

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
    .registers 6

    .line 109
    new-instance v0, Landroid/net/NetworkProvider;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    sget-object v2, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->TAG:Ljava/lang/String;

    invoke-direct {v0, p2, v1, v2}, Landroid/net/NetworkProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, v0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;-><init>(Landroid/os/Handler;Landroid/content/Context;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Handler;Landroid/content/Context;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;)V
    .registers 6

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    .line 116
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mHandler:Landroid/os/Handler;

    .line 117
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mContext:Landroid/content/Context;

    .line 118
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mProvider:Landroid/net/NetworkProvider;

    .line 119
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

    return-void
.end method


# virtual methods
.method protected addInterface(Ljava/lang/String;Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V
    .registers 14

    .line 150
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 151
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Interface with name "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " already exists."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 155
    :cond_21
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0, p4}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    new-instance p4, Landroid/net/EthernetNetworkSpecifier;

    invoke-direct {p4, p1}, Landroid/net/EthernetNetworkSpecifier;-><init>(Ljava/lang/String;)V

    .line 156
    invoke-virtual {v0, p4}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p4

    .line 157
    invoke-virtual {p4}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v6

    .line 160
    sget-object p4, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "addInterface, iface: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", capabilities: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mHandler:Landroid/os/Handler;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mContext:Landroid/content/Context;

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mProvider:Landroid/net/NetworkProvider;

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;Landroid/content/Context;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$Dependencies;)V

    .line 165
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method dump(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 670
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 671
    const-string p1, "Tracking interfaces:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 672
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 673
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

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

    .line 674
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    .line 675
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 676
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 677
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmIpClient(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Landroid/net/connectivity/android/net/ip/IpClientManager;

    move-result-object p3

    if-nez p3, :cond_56

    .line 678
    const-string p3, "IpClient is null"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 680
    :cond_56
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    goto :goto_1d

    .line 682
    :cond_5a
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    return-void
.end method

.method protected getAvailableInterfaces(Z)[Ljava/lang/String;
    .registers 3

    .line 135
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    .line 136
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda0;-><init>(Z)V

    .line 137
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda1;-><init>()V

    .line 138
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda2;-><init>()V

    .line 142
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda3;-><init>()V

    .line 143
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method protected getHwAddress(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 242
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 246
    :cond_8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    .line 247
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmHwAddress(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getInterfaceState(Ljava/lang/String;)I
    .registers 2

    .line 170
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 173
    :cond_c
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$fgetmLinkUp(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Z

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x2

    return p0
.end method

.method protected hasInterface(Ljava/lang/String;)Z
    .registers 2

    .line 236
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public register()V
    .registers 3

    .line 126
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mProvider:Landroid/net/NetworkProvider;

    invoke-virtual {v0, p0}, Landroid/net/ConnectivityManager;->registerNetworkProvider(Landroid/net/NetworkProvider;)I

    return-void
.end method

.method protected removeInterface(Ljava/lang/String;)Z
    .registers 3

    .line 207
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    if-eqz p0, :cond_f

    .line 209
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->-$$Nest$munregisterNetworkOfferAndStop(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)V

    const/4 p0, 0x1

    return p0

    .line 215
    :cond_f
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not tracked and cannot be removed"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method protected updateInterface(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V
    .registers 5

    .line 195
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 199
    :cond_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    .line 200
    invoke-virtual {v0, p2, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->updateInterface(Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V

    .line 201
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected updateInterfaceLinkState(Ljava/lang/String;Z)Z
    .registers 6

    .line 222
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 227
    :cond_8
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->TAG:Ljava/lang/String;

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

    .line 230
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->mTrackingInterfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    .line 231
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;->updateLinkState(Z)Z

    move-result p0

    return p0
.end method
