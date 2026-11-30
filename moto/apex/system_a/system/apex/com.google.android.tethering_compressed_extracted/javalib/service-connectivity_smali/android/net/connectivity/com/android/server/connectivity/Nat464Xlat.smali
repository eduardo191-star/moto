.class public Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;
.super Ljava/lang/Object;
.source "Nat464Xlat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;
    }
.end annotation


# static fields
.field private static final NETWORK_STATES:[Landroid/net/NetworkInfo$State;

.field private static final NETWORK_TYPES:[I

.field private static final TAG:Ljava/lang/String; = "Nat464Xlat"


# instance fields
.field private mBaseIface:Ljava/lang/String;

.field private final mClatCoordinator:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;

.field private final mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

.field private final mEnableClatOnCellular:Z

.field mIPv6Address:Ljava/net/Inet6Address;

.field private mIface:Ljava/lang/String;

.field private mNat64PrefixFromDns:Landroid/net/IpPrefix;

.field private mNat64PrefixFromRa:Landroid/net/IpPrefix;

.field private mNat64PrefixInUse:Landroid/net/IpPrefix;

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;

.field private final mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

.field private mPrefixDiscoveryRunning:Z

.field private mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x9

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 68
    filled-new-array {v1, v2, v0}, [I

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->NETWORK_TYPES:[I

    const/4 v0, 0x2

    .line 75
    new-array v0, v0, [Landroid/net/NetworkInfo$State;

    sget-object v3, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    aput-object v3, v0, v1

    sget-object v1, Landroid/net/NetworkInfo$State;->SUSPENDED:Landroid/net/NetworkInfo$State;

    aput-object v1, v0, v2

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->NETWORK_STATES:[Landroid/net/NetworkInfo$State;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/android/net/IDnsResolver;Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;)V
    .registers 6

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->IDLE:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    .line 115
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

    .line 116
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 117
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 118
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->getCellular464XlatEnabled()Z

    move-result p1

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mEnableClatOnCellular:Z

    .line 119
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-eqz p1, :cond_20

    .line 120
    invoke-virtual {p4, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->getClatCoordinator(Landroid/net/connectivity/android/net/INetd;)Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mClatCoordinator:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;

    return-void

    :cond_20
    const/4 p1, 0x0

    .line 122
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mClatCoordinator:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;

    return-void
.end method

.method private static convertv4ToClatv6(Landroid/net/IpPrefix;Ljava/net/Inet4Address;)Ljava/net/Inet6Address;
    .registers 5

    const/16 v0, 0x10

    .line 559
    new-array v0, v0, [B

    .line 561
    invoke-virtual {p0}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p0

    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-static {p0, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 562
    invoke-virtual {p1}, Ljava/net/Inet4Address;->getAddress()[B

    move-result-object p0

    const/4 p1, 0x4

    invoke-static {p0, v1, v0, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 565
    :try_start_1a
    invoke-static {v0}, Ljava/net/Inet6Address;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p0

    check-cast p0, Ljava/net/Inet6Address;
    :try_end_20
    .catch Ljava/net/UnknownHostException; {:try_start_1a .. :try_end_20} :catch_21

    return-object p0

    :catch_21
    move-exception p0

    .line 567
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    const-string v0, "getByAddress should never throw for a numeric address"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private enterRunningState()V
    .registers 2

    .line 236
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->RUNNING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    return-void
.end method

.method private enterStartingState(Ljava/lang/String;)V
    .registers 6

    .line 200
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->selectNat64Prefix()Landroid/net/IpPrefix;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixInUse:Landroid/net/IpPrefix;

    .line 202
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    const-string v1, "Error starting clatd on "

    if-eqz v0, :cond_2e

    .line 204
    :try_start_e
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mClatCoordinator:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getNetId()I

    move-result v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixInUse:Landroid/net/IpPrefix;

    invoke-virtual {v0, p1, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->clatStart(Ljava/lang/String;ILandroid/net/IpPrefix;)Ljava/lang/String;

    move-result-object v0
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_1a} :catch_1b

    goto :goto_4e

    :catch_1b
    move-exception v0

    .line 206
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4d

    .line 210
    :cond_2e
    :try_start_2e
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetd:Landroid/net/connectivity/android/net/INetd;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixInUse:Landroid/net/IpPrefix;

    invoke-virtual {v2}, Landroid/net/IpPrefix;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Landroid/net/connectivity/android/net/INetd;->clatdStart(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_3a} :catch_3b
    .catch Landroid/os/ServiceSpecificException; {:try_start_2e .. :try_end_3a} :catch_3b

    goto :goto_4e

    :catch_3b
    move-exception v0

    .line 212
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4d
    const/4 v0, 0x0

    .line 215
    :goto_4e
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "v4-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    .line 216
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mBaseIface:Ljava/lang/String;

    .line 217
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->STARTING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    .line 219
    :try_start_64
    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    check-cast p1, Ljava/net/Inet6Address;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIPv6Address:Ljava/net/Inet6Address;
    :try_end_6c
    .catch Ljava/lang/ClassCastException; {:try_start_64 .. :try_end_6c} :catch_6d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_64 .. :try_end_6c} :catch_6d
    .catch Ljava/lang/NullPointerException; {:try_start_64 .. :try_end_6c} :catch_6d

    goto :goto_81

    :catch_6d
    move-exception p1

    .line 221
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid IPv6 address "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 223
    :goto_81
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mPrefixDiscoveryRunning:Z

    if-eqz p1, :cond_8e

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isPrefixDiscoveryNeeded()Z

    move-result p1

    if-nez p1, :cond_8e

    .line 224
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->stopPrefixDiscovery()V

    .line 226
    :cond_8e
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mPrefixDiscoveryRunning:Z

    if-nez p1, :cond_97

    .line 227
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixInUse:Landroid/net/IpPrefix;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->setPrefix64(Landroid/net/IpPrefix;)V

    :cond_97
    return-void
.end method

.method private getLinkAddress(Ljava/lang/String;)Landroid/net/LinkAddress;
    .registers 4

    .line 476
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/INetd;->interfaceGetCfg(Ljava/lang/String;)Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;

    move-result-object p0

    .line 477
    new-instance p1, Landroid/net/LinkAddress;

    iget-object v0, p0, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->ipv4Addr:Ljava/lang/String;

    .line 478
    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->prefixLength:I

    invoke-direct {p1, v0, p0}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V
    :try_end_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_13} :catch_14
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_13} :catch_14
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_13} :catch_14

    return-object p1

    :catch_14
    move-exception p0

    .line 480
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error getting link properties: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private isPrefixDiscoveryNeeded()Z
    .registers 2

    .line 339
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->requiresClat(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixFromRa:Landroid/net/IpPrefix;

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private leaveStartedState()V
    .registers 3

    const/4 v0, 0x0

    .line 243
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixInUse:Landroid/net/IpPrefix;

    .line 244
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    .line 245
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mBaseIface:Ljava/lang/String;

    .line 246
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIPv6Address:Ljava/net/Inet6Address;

    .line 248
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mPrefixDiscoveryRunning:Z

    if-nez v1, :cond_10

    .line 249
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->setPrefix64(Landroid/net/IpPrefix;)V

    .line 252
    :cond_10
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isPrefixDiscoveryNeeded()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 253
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mPrefixDiscoveryRunning:Z

    if-nez v0, :cond_1d

    .line 254
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->startPrefixDiscovery()V

    .line 256
    :cond_1d
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->DISCOVERING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    return-void

    .line 258
    :cond_22
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->stopPrefixDiscovery()V

    .line 259
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->IDLE:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    return-void
.end method

.method private makeLinkProperties(Landroid/net/LinkAddress;)Landroid/net/LinkProperties;
    .registers 7

    .line 457
    new-instance v0, Landroid/net/LinkProperties;

    invoke-direct {v0}, Landroid/net/LinkProperties;-><init>()V

    .line 458
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/LinkProperties;->setInterfaceName(Ljava/lang/String;)V

    .line 466
    new-instance v1, Landroid/net/RouteInfo;

    new-instance v2, Landroid/net/LinkAddress;

    sget-object v3, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV4_ADDR_ANY:Ljava/net/Inet4Address;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 468
    invoke-virtual {p1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    invoke-direct {v1, v2, v3, p0}, Landroid/net/RouteInfo;-><init>(Landroid/net/LinkAddress;Ljava/net/InetAddress;Ljava/lang/String;)V

    .line 469
    invoke-virtual {v0, v1}, Landroid/net/LinkProperties;->addRoute(Landroid/net/RouteInfo;)Z

    .line 470
    invoke-virtual {v0, p1}, Landroid/net/LinkProperties;->addLinkAddress(Landroid/net/LinkAddress;)Z

    return-object v0
.end method

.method private maybeHandleNat64PrefixChange()V
    .registers 5

    .line 353
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->selectNat64Prefix()Landroid/net/IpPrefix;

    move-result-object v0

    .line 354
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixInUse:Landroid/net/IpPrefix;

    invoke-static {v1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 355
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "NAT64 prefix changed from "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixInUse:Landroid/net/IpPrefix;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->stop()V

    .line 361
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->update()V

    :cond_2f
    return-void
.end method

.method private selectNat64Prefix()Landroid/net/IpPrefix;
    .registers 2

    .line 417
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixFromRa:Landroid/net/IpPrefix;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixFromDns:Landroid/net/IpPrefix;

    return-object p0
.end method

.method private setPrefix64(Landroid/net/IpPrefix;)V
    .registers 6

    if-eqz p1, :cond_7

    .line 343
    invoke-virtual {p1}, Landroid/net/IpPrefix;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_7
    const-string v0, ""

    .line 345
    :goto_9
    :try_start_9
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getNetId()I

    move-result v2

    invoke-interface {v1, v2, v0}, Landroid/net/connectivity/android/net/IDnsResolver;->setPrefix64(ILjava/lang/String;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_12} :catch_13
    .catch Landroid/os/ServiceSpecificException; {:try_start_9 .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception v0

    .line 347
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error setting NAT64 prefix on netId "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getNetId()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " to "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private startPrefixDiscovery()V
    .registers 5

    .line 319
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getNetId()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/net/connectivity/android/net/IDnsResolver;->startPrefix64Discovery(I)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_a
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_2a

    :catch_a
    move-exception v0

    .line 321
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error starting prefix discovery on netId "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getNetId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2a
    const/4 v0, 0x1

    .line 323
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mPrefixDiscoveryRunning:Z

    return-void
.end method

.method private stopPrefixDiscovery()V
    .registers 5

    .line 328
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getNetId()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/net/connectivity/android/net/IDnsResolver;->stopPrefix64Discovery(I)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_a
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_2a

    :catch_a
    move-exception v0

    .line 330
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error stopping prefix discovery on netId "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getNetId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2a
    const/4 v0, 0x0

    .line 332
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mPrefixDiscoveryRunning:Z

    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 3

    .line 604
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 608
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 609
    const-string v0, "ClatCoordinator:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 610
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 611
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mClatCoordinator:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    .line 612
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    return-void

    .line 614
    :cond_1d
    const-string p0, "<not started>"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_22
    return-void
.end method

.method public dumpRawBpfMap(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Z)V
    .registers 4

    .line 626
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 627
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mClatCoordinator:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->dumpRawMap(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Z)V

    :cond_b
    return-void
.end method

.method public fixupLinkProperties(Landroid/net/LinkProperties;Landroid/net/LinkProperties;)V
    .registers 6

    .line 436
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->selectNat64Prefix()Landroid/net/IpPrefix;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/net/LinkProperties;->setNat64Prefix(Landroid/net/IpPrefix;)V

    .line 438
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isRunning()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_53

    .line 441
    :cond_e
    invoke-virtual {p2}, Landroid/net/LinkProperties;->getAllInterfaceNames()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_53

    .line 445
    :cond_1b
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "clatd running, updating NAI for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getStackedLinks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_38
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkProperties;

    .line 449
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 450
    invoke-virtual {p2, v0}, Landroid/net/LinkProperties;->addStackedLink(Landroid/net/LinkProperties;)Z

    :cond_53
    :goto_53
    return-void
.end method

.method public getClatv4SrcAddress()Ljava/net/Inet4Address;
    .registers 3

    .line 589
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->handler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 590
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isStarted()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_11

    return-object v1

    .line 592
    :cond_11
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getLinkAddress(Ljava/lang/String;)Landroid/net/LinkAddress;

    move-result-object p0

    if-nez p0, :cond_1a

    return-object v1

    .line 595
    :cond_1a
    invoke-virtual {p0}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p0

    check-cast p0, Ljava/net/Inet4Address;

    return-object p0
.end method

.method public getClatv6SrcAddress()Ljava/net/Inet6Address;
    .registers 2

    .line 578
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->handler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 580
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIPv6Address:Ljava/net/Inet6Address;

    return-object p0
.end method

.method protected getNetId()I
    .registers 1

    .line 638
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {p0}, Landroid/net/Network;->getNetId()I

    move-result p0

    return p0
.end method

.method public handleInterfaceLinkStateChanged(Ljava/lang/String;Z)V
    .registers 5

    .line 504
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->handler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 505
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isStarting()Z

    move-result v0

    if-eqz v0, :cond_65

    if-eqz p2, :cond_65

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    invoke-static {p2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1a

    goto :goto_65

    .line 509
    :cond_1a
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getLinkAddress(Ljava/lang/String;)Landroid/net/LinkAddress;

    move-result-object p2

    if-nez p2, :cond_34

    .line 511
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "clatAddress was null for stacked iface "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 515
    :cond_34
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mBaseIface:Ljava/lang/String;

    filled-new-array {v0, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "interface %s is up, adding stacked link %s on top of %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->enterRunningState()V

    .line 518
    new-instance p1, Landroid/net/LinkProperties;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-direct {p1, v0}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    .line 519
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->makeLinkProperties(Landroid/net/LinkAddress;)Landroid/net/LinkProperties;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/net/LinkProperties;->addStackedLink(Landroid/net/LinkProperties;)Z

    .line 520
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->connService()Landroid/net/connectivity/com/android/server/ConnectivityService;

    move-result-object p2

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p2, p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->handleUpdateLinkProperties(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/LinkProperties;)V

    :cond_65
    :goto_65
    return-void
.end method

.method public handleInterfaceRemoved(Ljava/lang/String;)V
    .registers 5

    .line 528
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->handler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 529
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_18

    .line 532
    :cond_12
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isRunning()Z

    move-result v0

    if-nez v0, :cond_19

    :goto_18
    return-void

    .line 536
    :cond_19
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "interface "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " removed"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->stop()V

    return-void
.end method

.method protected isCellular464XlatEnabled()Z
    .registers 1

    .line 643
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mEnableClatOnCellular:Z

    return p0
.end method

.method public isRunning()Z
    .registers 2

    .line 192
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->RUNNING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    if-ne p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public isStarted()Z
    .registers 2

    .line 178
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->STARTING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    if-eq p0, v0, :cond_d

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->RUNNING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    if-ne p0, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    return p0

    :cond_d
    :goto_d
    const/4 p0, 0x1

    return p0
.end method

.method public isStarting()Z
    .registers 2

    .line 185
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->STARTING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    if-ne p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method protected requiresClat(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z
    .registers 9

    .line 137
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->NETWORK_TYPES:[I

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkInfo:Landroid/net/NetworkInfo;

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([II)Z

    move-result v0

    .line 138
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->NETWORK_STATES:[Landroid/net/NetworkInfo$State;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkInfo:Landroid/net/NetworkInfo;

    invoke-virtual {v2}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    .line 143
    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/4 v3, 0x7

    invoke-virtual {v2, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    .line 147
    iget-object v3, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_33

    .line 148
    invoke-virtual {v3}, Landroid/net/LinkProperties;->hasGlobalIpv6Address()Z

    move-result v6

    if-eqz v6, :cond_33

    .line 149
    invoke-virtual {v3}, Landroid/net/LinkProperties;->hasIpv4Address()Z

    move-result v3

    if-nez v3, :cond_33

    move v3, v4

    goto :goto_34

    :cond_33
    move v3, v5

    .line 152
    :goto_34
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->netAgentConfig()Landroid/net/NetworkAgentConfig;

    move-result-object v6

    if-eqz v6, :cond_44

    .line 153
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->netAgentConfig()Landroid/net/NetworkAgentConfig;

    move-result-object v6

    iget-boolean v6, v6, Landroid/net/NetworkAgentConfig;->skip464xlat:Z

    if-eqz v6, :cond_44

    move v6, v4

    goto :goto_45

    :cond_44
    move v6, v5

    :goto_45
    if-nez v0, :cond_49

    if-eqz v2, :cond_64

    :cond_49
    if-eqz v1, :cond_64

    if-eqz v3, :cond_64

    if-nez v6, :cond_64

    .line 156
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_64

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p1, v5}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    if-eqz p1, :cond_63

    .line 157
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isCellular464XlatEnabled()Z

    move-result p0

    if-eqz p0, :cond_64

    :cond_63
    return v4

    :cond_64
    return v5
.end method

.method public setNat64PrefixFromDns(Landroid/net/IpPrefix;)V
    .registers 2

    .line 425
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixFromDns:Landroid/net/IpPrefix;

    return-void
.end method

.method public setNat64PrefixFromRa(Landroid/net/IpPrefix;)V
    .registers 2

    .line 421
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixFromRa:Landroid/net/IpPrefix;

    return-void
.end method

.method protected shouldStartClat(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z
    .registers 3

    .line 169
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    .line 170
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->requiresClat(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result p0

    if-eqz p0, :cond_12

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getNat64Prefix()Landroid/net/IpPrefix;

    move-result-object p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method protected start()V
    .registers 4

    .line 265
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 266
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    const-string v0, "startClat: already started"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 270
    :cond_e
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_20

    .line 272
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    const-string v0, "startClat: Can\'t start clat on null interface"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 276
    :cond_20
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    const-string v2, "Starting clatd on "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->enterStartingState(Ljava/lang/String;)V

    return-void
.end method

.method protected stop()V
    .registers 6

    .line 282
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isStarted()Z

    move-result v0

    if-nez v0, :cond_e

    .line 283
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    const-string v0, "stopClat: already stopped"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 287
    :cond_e
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stopping clatd on "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mBaseIface:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    const-string v1, ": "

    const-string v2, "Error stopping clatd on "

    if-eqz v0, :cond_4e

    .line 290
    :try_start_2d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mClatCoordinator:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->clatStop()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_32} :catch_33

    goto :goto_70

    :catch_33
    move-exception v0

    .line 292
    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mBaseIface:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_70

    .line 296
    :cond_4e
    :try_start_4e
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetd:Landroid/net/connectivity/android/net/INetd;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mBaseIface:Ljava/lang/String;

    invoke-interface {v0, v3}, Landroid/net/connectivity/android/net/INetd;->clatdStop(Ljava/lang/String;)V
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_4e .. :try_end_55} :catch_56
    .catch Landroid/os/ServiceSpecificException; {:try_start_4e .. :try_end_55} :catch_56

    goto :goto_70

    :catch_56
    move-exception v0

    .line 298
    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mBaseIface:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    :goto_70
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    .line 303
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isRunning()Z

    move-result v1

    .line 308
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->leaveStartedState()V

    if-eqz v1, :cond_92

    .line 311
    new-instance v1, Landroid/net/LinkProperties;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-direct {v1, v2}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    .line 312
    invoke-virtual {v1, v0}, Landroid/net/LinkProperties;->removeStackedLink(Ljava/lang/String;)Z

    .line 313
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->connService()Landroid/net/connectivity/com/android/server/ConnectivityService;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v0, p0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->handleUpdateLinkProperties(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/LinkProperties;)V

    :cond_92
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 633
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mBaseIface: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mBaseIface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIface: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mIface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public translateV4toV6(Ljava/net/Inet4Address;)Ljava/net/Inet6Address;
    .registers 3

    .line 550
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->handler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 551
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isStarted()Z

    move-result v0

    if-nez v0, :cond_11

    const/4 p0, 0x0

    return-object p0

    .line 553
    :cond_11
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNat64PrefixInUse:Landroid/net/IpPrefix;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->convertv4ToClatv6(Landroid/net/IpPrefix;Ljava/net/Inet4Address;)Ljava/net/Inet6Address;

    move-result-object p0

    return-object p0
.end method

.method public update()V
    .registers 3

    .line 370
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_3e

    const/4 v1, 0x1

    if-eq v0, v1, :cond_22

    const/4 v1, 0x2

    if-eq v0, v1, :cond_12

    const/4 v1, 0x3

    if-eq v0, v1, :cond_12

    goto :goto_57

    .line 398
    :cond_12
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->shouldStartClat(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 399
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->stop()V

    return-void

    .line 403
    :cond_1e
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->maybeHandleNat64PrefixChange()V

    return-void

    .line 381
    :cond_22
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->shouldStartClat(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 383
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->start()V

    return-void

    .line 386
    :cond_2e
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->requiresClat(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v0

    if-nez v0, :cond_57

    .line 388
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->stopPrefixDiscovery()V

    .line 389
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->IDLE:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    return-void

    .line 372
    :cond_3e
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isPrefixDiscoveryNeeded()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 373
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->startPrefixDiscovery()V

    .line 374
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->DISCOVERING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mState:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    return-void

    .line 375
    :cond_4c
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->mNetwork:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->requiresClat(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v0

    if-eqz v0, :cond_57

    .line 376
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->start()V

    :cond_57
    :goto_57
    return-void
.end method
