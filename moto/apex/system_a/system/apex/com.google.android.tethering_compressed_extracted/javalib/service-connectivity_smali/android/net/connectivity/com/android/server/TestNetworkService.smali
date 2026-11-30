.class Landroid/net/connectivity/com/android/server/TestNetworkService;
.super Landroid/net/connectivity/android/net/ITestNetworkManager$Stub;
.source "TestNetworkService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;
    }
.end annotation


# static fields
.field private static final sTestTunIndex:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private final mCm:Landroid/net/ConnectivityManager;

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private final mHandlerThread:Landroid/os/HandlerThread;

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;

.field private final mNetworkProvider:Landroid/net/NetworkProvider;

.field private final mTestNetworkTracker:Landroid/util/SparseArray;


# direct methods
.method static bridge synthetic -$$Nest$fgetmTestNetworkTracker(Landroid/net/connectivity/com/android/server/TestNetworkService;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mTestNetworkTracker:Landroid/util/SparseArray;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 68
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/server/TestNetworkService;->sTestTunIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 80
    invoke-direct {p0}, Landroid/net/connectivity/android/net/ITestNetworkManager$Stub;-><init>()V

    .line 168
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mTestNetworkTracker:Landroid/util/SparseArray;

    .line 81
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "TestNetworkServiceThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mHandlerThread:Landroid/os/HandlerThread;

    .line 82
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 83
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mHandler:Landroid/os/Handler;

    .line 85
    const-string v0, "missing Context"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mContext:Landroid/content/Context;

    .line 86
    const-string v0, "netd"

    .line 87
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    invoke-static {v0}, Landroid/net/connectivity/android/net/INetd$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetd;

    move-result-object v0

    const-string v2, "could not get netd instance"

    .line 86
    invoke-static {v0, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/net/connectivity/android/net/INetd;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 89
    const-class v0, Landroid/net/ConnectivityManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mCm:Landroid/net/ConnectivityManager;

    .line 90
    new-instance v2, Landroid/net/NetworkProvider;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    const-string v3, "TestNetworkProvider"

    invoke-direct {v2, p1, v1, v3}, Landroid/net/NetworkProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mNetworkProvider:Landroid/net/NetworkProvider;

    .line 92
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p0

    .line 94
    :try_start_5b
    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->registerNetworkProvider(Landroid/net/NetworkProvider;)I
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_62

    .line 96
    invoke-static {p0, p1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_62
    move-exception v0

    invoke-static {p0, p1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 97
    throw v0
.end method

.method public static enforceTestNetworkPermissions(Landroid/content/Context;)V
    .registers 3

    .line 392
    const-string v0, "android.permission.MANAGE_TEST_NETWORKS"

    const-string v1, "TestNetworkService"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static isValidInterfaceName(Ljava/lang/String;)Z
    .registers 2

    .line 104
    const-string v0, "v4-testtun"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "v4-testtap"

    .line 105
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method private registerTestNetworkAgent(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/LinkProperties;ZI[ILandroid/os/IBinder;)Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;
    .registers 23

    move-object/from16 v0, p3

    move-object/from16 v1, p4

    .line 251
    const-string v2, "missing Looper"

    invoke-static {p1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 252
    const-string v2, "missing Context"

    move-object/from16 v5, p2

    invoke-static {v5, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 256
    new-instance v7, Landroid/net/NetworkCapabilities;

    invoke-direct {v7}, Landroid/net/NetworkCapabilities;-><init>()V

    .line 257
    invoke-virtual {v7}, Landroid/net/NetworkCapabilities;->clearAll()V

    const/4 v2, 0x7

    .line 258
    invoke-virtual {v7, v2}, Landroid/net/NetworkCapabilities;->addTransportType(I)Landroid/net/NetworkCapabilities;

    const/16 v2, 0x15

    .line 259
    invoke-virtual {v7, v2}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    const/16 v2, 0xd

    .line 260
    invoke-virtual {v7, v2}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    const/16 v2, 0x1c

    .line 261
    invoke-virtual {v7, v2}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    const/16 v2, 0xf

    .line 262
    invoke-virtual {v7, v2}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    const/16 v2, 0x25

    .line 263
    invoke-virtual {v7, v2}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    .line 264
    new-instance v2, Landroid/net/TestNetworkSpecifier;

    invoke-direct {v2, v0}, Landroid/net/TestNetworkSpecifier;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Landroid/net/NetworkCapabilities;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities;

    move-object/from16 v2, p7

    .line 265
    invoke-virtual {v7, v2}, Landroid/net/NetworkCapabilities;->setAdministratorUids([I)Landroid/net/NetworkCapabilities;

    if-nez p5, :cond_49

    const/16 v2, 0xb

    .line 267
    invoke-virtual {v7, v2}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    :cond_49
    if-nez v1, :cond_52

    .line 272
    new-instance v1, Landroid/net/LinkProperties;

    invoke-direct {v1}, Landroid/net/LinkProperties;-><init>()V

    move-object v8, v1

    goto :goto_60

    .line 274
    :cond_52
    new-instance v2, Landroid/net/LinkProperties;

    invoke-direct {v2, v1}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    .line 277
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, v1}, Landroid/net/LinkProperties;->setLinkAddresses(Ljava/util/Collection;)V

    move-object v8, v2

    .line 279
    :goto_60
    invoke-virtual {v8, v0}, Landroid/net/LinkProperties;->setInterfaceName(Ljava/lang/String;)V

    .line 283
    invoke-static {v0}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v1

    .line 284
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "No such network interface found: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 286
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :cond_83
    :goto_83
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_bd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/net/InterfaceAddress;

    .line 287
    new-instance v9, Landroid/net/LinkAddress;

    .line 288
    invoke-virtual {v6}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v10

    invoke-virtual {v6}, Ljava/net/InterfaceAddress;->getNetworkPrefixLength()S

    move-result v11

    invoke-direct {v9, v10, v11}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 287
    invoke-virtual {v8, v9}, Landroid/net/LinkProperties;->addLinkAddress(Landroid/net/LinkAddress;)Z

    .line 290
    invoke-virtual {v6}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v9

    instance-of v9, v9, Ljava/net/Inet6Address;

    const/4 v10, 0x1

    if-eqz v9, :cond_b3

    .line 291
    invoke-virtual {v6}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v6}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v6

    xor-int/2addr v6, v10

    or-int/2addr v4, v6

    goto :goto_83

    .line 292
    :cond_b3
    invoke-virtual {v6}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    instance-of v6, v6, Ljava/net/Inet4Address;

    if-eqz v6, :cond_83

    move v3, v10

    goto :goto_83

    :cond_bd
    const/4 v1, 0x0

    if-eqz v3, :cond_cf

    .line 299
    new-instance v3, Landroid/net/RouteInfo;

    new-instance v6, Landroid/net/IpPrefix;

    sget-object v9, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV4_ADDR_ANY:Ljava/net/Inet4Address;

    invoke-direct {v6, v9, v2}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    invoke-direct {v3, v6, v1, v0}, Landroid/net/RouteInfo;-><init>(Landroid/net/IpPrefix;Ljava/net/InetAddress;Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Landroid/net/LinkProperties;->addRoute(Landroid/net/RouteInfo;)Z

    :cond_cf
    if-eqz v4, :cond_e0

    .line 303
    new-instance v3, Landroid/net/RouteInfo;

    new-instance v4, Landroid/net/IpPrefix;

    sget-object v6, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV6_ADDR_ANY:Ljava/net/Inet6Address;

    invoke-direct {v4, v6, v2}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    invoke-direct {v3, v4, v1, v0}, Landroid/net/RouteInfo;-><init>(Landroid/net/IpPrefix;Ljava/net/InetAddress;Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Landroid/net/LinkProperties;->addRoute(Landroid/net/RouteInfo;)Z

    .line 309
    :cond_e0
    new-instance v3, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;

    new-instance v0, Landroid/net/NetworkAgentConfig$Builder;

    invoke-direct {v0}, Landroid/net/NetworkAgentConfig$Builder;-><init>()V

    const/16 v1, 0x12

    .line 310
    invoke-virtual {v0, v1}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyType(I)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object v0

    .line 311
    invoke-virtual {v0}, Landroid/net/NetworkAgentConfig$Builder;->build()Landroid/net/NetworkAgentConfig;

    move-result-object v9

    iget-object v12, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mNetworkProvider:Landroid/net/NetworkProvider;

    const/4 v13, 0x0

    move-object v4, p0

    move-object v6, p1

    move/from16 v10, p6

    move-object/from16 v11, p8

    invoke-direct/range {v3 .. v13}, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;-><init>(Landroid/net/connectivity/com/android/server/TestNetworkService;Landroid/content/Context;Landroid/os/Looper;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;ILandroid/os/IBinder;Landroid/net/NetworkProvider;Landroid/net/connectivity/com/android/server/TestNetworkService-IA;)V

    .line 312
    invoke-virtual {v3}, Landroid/net/NetworkAgent;->register()Landroid/net/Network;

    .line 313
    invoke-virtual {v3}, Landroid/net/NetworkAgent;->markConnected()V

    return-object v3
.end method


# virtual methods
.method public createInterface(ZZZZ[Landroid/net/LinkAddress;Ljava/lang/String;)Landroid/net/TestNetworkInterface;
    .registers 16

    .line 117
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/TestNetworkService;->enforceTestNetworkPermissions(Landroid/content/Context;)V

    .line 119
    const-string v0, "missing linkAddrs"

    invoke-static {p5, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    if-nez p6, :cond_2a

    if-eqz p1, :cond_11

    .line 123
    const-string p6, "testtun"

    goto :goto_13

    :cond_11
    const-string p6, "testtap"

    .line 124
    :goto_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p6, Landroid/net/connectivity/com/android/server/TestNetworkService;->sTestTunIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p6}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result p6

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    :goto_28
    move-object v4, p6

    goto :goto_31

    .line 125
    :cond_2a
    invoke-static {p6}, Landroid/net/connectivity/com/android/server/TestNetworkService;->isValidInterfaceName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8d

    goto :goto_28

    .line 129
    :goto_31
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v7

    .line 138
    :try_start_35
    invoke-static {p1, p2, p3, v4}, Landroid/net/connectivity/com/android/net/module/util/ServiceConnectivityJni;->createTunTap(ZZZLjava/lang/String;)I

    move-result p1

    .line 137
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    if-eqz p4, :cond_5c

    .line 143
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    const-string v5, "router_solicitation_delay"

    const-string v6, "0"

    const/4 v2, 0x6

    const/4 v3, 0x1

    invoke-interface/range {v1 .. v6}, Landroid/net/connectivity/android/net/INetd;->setProcSysNet(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    const-string v5, "dad_transmits"

    const-string v6, "0"

    const/4 v2, 0x6

    const/4 v3, 0x1

    invoke-interface/range {v1 .. v6}, Landroid/net/connectivity/android/net/INetd;->setProcSysNet(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5c

    :catchall_56
    move-exception v0

    move-object p0, v0

    goto :goto_89

    :catch_59
    move-exception v0

    move-object p0, v0

    goto :goto_84

    .line 148
    :cond_5c
    :goto_5c
    array-length p2, p5

    const/4 p4, 0x0

    :goto_5e
    if-ge p4, p2, :cond_76

    aget-object p6, p5, p4

    .line 149
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 151
    invoke-virtual {p6}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    .line 152
    invoke-virtual {p6}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result p6

    .line 149
    invoke-interface {v0, v4, v1, p6}, Landroid/net/connectivity/android/net/INetd;->interfaceAddAddress(Ljava/lang/String;Ljava/lang/String;I)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_5e

    :cond_76
    if-eqz p3, :cond_7b

    .line 156
    invoke-static {v4}, Landroid/net/connectivity/com/android/net/module/util/ServiceConnectivityJni;->bringUpInterface(Ljava/lang/String;)V

    .line 159
    :cond_7b
    new-instance p0, Landroid/net/TestNetworkInterface;

    invoke-direct {p0, p1, v4}, Landroid/net/TestNetworkInterface;-><init>(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;)V
    :try_end_80
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_80} :catch_59
    .catchall {:try_start_35 .. :try_end_80} :catchall_56

    .line 163
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    .line 161
    :goto_84
    :try_start_84
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
    :try_end_89
    .catchall {:try_start_84 .. :try_end_89} :catchall_56

    .line 163
    :goto_89
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 164
    throw p0

    .line 126
    :cond_8d
    const-string p0, "invalid interface name requested: "

    invoke-virtual {p0, p6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setCarrierEnabled(Landroid/net/TestNetworkInterface;Z)V
    .registers 4

    .line 398
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mContext:Landroid/content/Context;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService;->enforceTestNetworkPermissions(Landroid/content/Context;)V

    .line 399
    invoke-virtual {p1}, Landroid/net/TestNetworkInterface;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    .line 400
    invoke-virtual {p1}, Landroid/net/TestNetworkInterface;->getFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v0

    .line 399
    invoke-static {p0, v0, p2}, Landroid/net/connectivity/com/android/net/module/util/ServiceConnectivityJni;->setTunTapCarrierEnabled(Ljava/lang/String;IZ)V

    .line 405
    :try_start_14
    invoke-virtual {p1}, Landroid/net/TestNetworkInterface;->getFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_1b} :catch_1b

    :catch_1b
    return-void
.end method

.method public setupTestNetwork(Ljava/lang/String;Landroid/net/LinkProperties;Z[ILandroid/os/IBinder;)V
    .registers 16

    .line 330
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/TestNetworkService;->enforceTestNetworkPermissions(Landroid/content/Context;)V

    .line 332
    const-string v1, "missing Iface"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 333
    const-string v1, "missing IBinder"

    invoke-static {p5, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 335
    const-string v1, "ipsec"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_26

    const-string v1, "testtun"

    .line 336
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    goto :goto_26

    .line 337
    :cond_20
    const-string v0, "Cannot create network for non ipsec, non-testtun interface"

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 347
    :cond_26
    :goto_26
    :try_start_26
    iget-object v9, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mTestNetworkTracker:Landroid/util/SparseArray;

    monitor-enter v9
    :try_end_29
    .catch Ljava/net/SocketException; {:try_start_26 .. :try_end_29} :catch_57
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_29} :catch_51

    .line 348
    :try_start_29
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mHandler:Landroid/os/Handler;

    .line 350
    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mContext:Landroid/content/Context;

    .line 355
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v7, p4

    move-object v8, p5

    .line 349
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/TestNetworkService;->registerTestNetworkAgent(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/LinkProperties;ZI[ILandroid/os/IBinder;)Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;

    move-result-object v1

    .line 359
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mTestNetworkTracker:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/net/NetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Network;->getNetId()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 360
    monitor-exit v9

    return-void

    :catchall_4e
    move-exception v0

    monitor-exit v9
    :try_end_50
    .catchall {:try_start_29 .. :try_end_50} :catchall_4e

    :try_start_50
    throw v0
    :try_end_51
    .catch Ljava/net/SocketException; {:try_start_50 .. :try_end_51} :catch_57
    .catch Landroid/os/RemoteException; {:try_start_50 .. :try_end_51} :catch_51

    :catch_51
    move-exception v0

    .line 364
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    :catch_57
    move-exception v0

    .line 362
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public teardownTestNetwork(I)V
    .registers 3

    .line 371
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/TestNetworkService;->enforceTestNetworkPermissions(Landroid/content/Context;)V

    .line 374
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mTestNetworkTracker:Landroid/util/SparseArray;

    monitor-enter v0

    .line 375
    :try_start_8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/TestNetworkService;->mTestNetworkTracker:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;

    .line 376
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_28

    if-nez p0, :cond_14

    return-void

    .line 380
    :cond_14
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;)I

    move-result p1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    if-ne p1, v0, :cond_22

    .line 385
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;->-$$Nest$mteardown(Landroid/net/connectivity/com/android/server/TestNetworkService$TestNetworkAgent;)V

    return-void

    .line 381
    :cond_22
    const-string p0, "Attempted to modify other user\'s test networks"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :catchall_28
    move-exception p0

    .line 376
    :try_start_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    throw p0
.end method
