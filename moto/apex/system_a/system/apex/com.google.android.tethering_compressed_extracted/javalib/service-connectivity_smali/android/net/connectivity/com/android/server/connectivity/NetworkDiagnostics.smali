.class public Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;
.super Ljava/lang/Object;
.source "NetworkDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$SimpleSocketCheck;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;
    }
.end annotation


# static fields
.field private static final TEST_DNS4:Ljava/net/InetAddress;

.field private static final TEST_DNS6:Ljava/net/InetAddress;


# instance fields
.field private final mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mDeadlineTime:J

.field private final mDescription:Ljava/lang/String;

.field private final mDnsTlsChecks:Ljava/util/Map;

.field private final mDnsUdpChecks:Ljava/util/Map;

.field private final mExplicitSourceIcmpChecks:Ljava/util/Map;

.field private final mIcmpChecks:Ljava/util/Map;

.field private final mInterfaceIndex:Ljava/lang/Integer;

.field private final mLinkProperties:Landroid/net/LinkProperties;

.field private final mNetwork:Landroid/net/Network;

.field private final mPrivateDnsCfg:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

.field private final mStartTime:J

.field private final mTimeoutMs:J


# direct methods
.method static bridge synthetic -$$Nest$fgetmCountDownLatch(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeadlineTime(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDeadlineTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmNetwork(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)Landroid/net/Network;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mNetwork:Landroid/net/Network;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetAddressWithScopeIdIfNecessary(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;)Ljava/net/InetAddress;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->getAddressWithScopeIdIfNecessary(Ljava/net/InetAddress;)Ljava/net/InetAddress;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smnow()J
    .registers 2

    .line 0
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->now()J

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$smsocketAddressToString(Ljava/net/SocketAddress;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->socketAddressToString(Ljava/net/SocketAddress;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 112
    const-string v0, "8.8.8.8"

    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->TEST_DNS4:Ljava/net/InetAddress;

    .line 113
    const-string v0, "2001:4860:4860::8888"

    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->TEST_DNS6:Ljava/net/InetAddress;

    return-void
.end method

.method public constructor <init>(Landroid/net/Network;Landroid/net/LinkProperties;Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;J)V
    .registers 8

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 187
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mIcmpChecks:Ljava/util/Map;

    .line 188
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mExplicitSourceIcmpChecks:Ljava/util/Map;

    .line 190
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsUdpChecks:Ljava/util/Map;

    .line 191
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsTlsChecks:Ljava/util/Map;

    .line 197
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mNetwork:Landroid/net/Network;

    .line 198
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mLinkProperties:Landroid/net/LinkProperties;

    .line 199
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mPrivateDnsCfg:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    .line 200
    invoke-virtual {p2}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->getInterfaceIndex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mInterfaceIndex:Ljava/lang/Integer;

    .line 201
    iput-wide p4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mTimeoutMs:J

    .line 202
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->now()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mStartTime:J

    add-long/2addr v0, p4

    .line 203
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDeadlineTime:J

    .line 210
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->TEST_DNS4:Ljava/net/InetAddress;

    invoke-virtual {p2, p1}, Landroid/net/LinkProperties;->isReachable(Ljava/net/InetAddress;)Z

    move-result p3

    if-eqz p3, :cond_45

    .line 211
    invoke-virtual {p2, p1}, Landroid/net/LinkProperties;->addDnsServer(Ljava/net/InetAddress;)Z

    .line 216
    :cond_45
    invoke-virtual {p2}, Landroid/net/LinkProperties;->hasGlobalIpv6Address()Z

    move-result p1

    if-eqz p1, :cond_56

    invoke-virtual {p2}, Landroid/net/LinkProperties;->hasIpv6DefaultRoute()Z

    move-result p1

    if-eqz p1, :cond_56

    .line 217
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->TEST_DNS6:Ljava/net/InetAddress;

    invoke-virtual {p2, p1}, Landroid/net/LinkProperties;->addDnsServer(Ljava/net/InetAddress;)Z

    .line 220
    :cond_56
    invoke-virtual {p2}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5e
    :goto_5e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/RouteInfo;

    .line 221
    invoke-virtual {p2}, Landroid/net/RouteInfo;->getType()I

    move-result p3

    const/4 p4, 0x1

    if-ne p3, p4, :cond_5e

    invoke-virtual {p2}, Landroid/net/RouteInfo;->hasGateway()Z

    move-result p3

    if-eqz p3, :cond_5e

    .line 222
    invoke-virtual {p2}, Landroid/net/RouteInfo;->getGateway()Ljava/net/InetAddress;

    move-result-object p3

    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->getAddressWithScopeIdIfNecessary(Ljava/net/InetAddress;)Ljava/net/InetAddress;

    move-result-object p3

    .line 223
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->prepareIcmpMeasurements(Ljava/net/InetAddress;)V

    .line 224
    invoke-virtual {p2}, Landroid/net/RouteInfo;->isIPv6Default()Z

    move-result p2

    if-eqz p2, :cond_5e

    .line 225
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->prepareExplicitSourceIcmpMeasurements(Ljava/net/InetAddress;)V

    goto :goto_5e

    .line 230
    :cond_8c
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_96
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_ad

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/net/InetAddress;

    .line 231
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->prepareIcmpMeasurements(Ljava/net/InetAddress;)V

    .line 232
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->prepareDnsMeasurement(Ljava/net/InetAddress;)V

    const/4 p3, 0x0

    .line 236
    invoke-direct {p0, p3, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->prepareDnsTlsMeasurement(Ljava/lang/String;Ljava/net/InetAddress;)V

    goto :goto_96

    .line 239
    :cond_ad
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mPrivateDnsCfg:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    iget-object p1, p1, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->ips:[Ljava/net/InetAddress;

    array-length p2, p1

    const/4 p3, 0x0

    :goto_b3
    if-ge p3, p2, :cond_c9

    aget-object p4, p1, p3

    .line 243
    iget-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {p5, p4}, Landroid/net/LinkProperties;->isReachable(Ljava/net/InetAddress;)Z

    move-result p5

    if-eqz p5, :cond_c6

    .line 245
    iget-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mPrivateDnsCfg:Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    iget-object p5, p5, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;->hostname:Ljava/lang/String;

    invoke-direct {p0, p5, p4}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->prepareDnsTlsMeasurement(Ljava/lang/String;Ljava/net/InetAddress;)V

    :cond_c6
    add-int/lit8 p3, p3, 0x1

    goto :goto_b3

    .line 249
    :cond_c9
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->totalMeasurementCount()I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    .line 251
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->startMeasurements()V

    .line 253
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "ifaces{"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {p2}, Landroid/net/LinkProperties;->getAllInterfaceNames()Ljava/util/List;

    move-result-object p2

    const-string p3, ","

    invoke-static {p3, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "} index{"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mInterfaceIndex:Ljava/lang/Integer;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "} network{"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mNetwork:Landroid/net/Network;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "} nethandle{"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mNetwork:Landroid/net/Network;

    .line 256
    invoke-virtual {p2}, Landroid/net/Network;->getNetworkHandle()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "}"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDescription:Ljava/lang/String;

    return-void
.end method

.method private addPayloadIcmpMeasurement(Ljava/net/InetAddress;I)V
    .registers 7

    if-gez p2, :cond_3

    goto :goto_2a

    .line 335
    :cond_3
    new-instance v0, Landroid/util/Pair;

    .line 336
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 337
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mIcmpChecks:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    .line 338
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)V

    .line 339
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;

    invoke-direct {v3, p0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;ILandroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->thread:Ljava/lang/Thread;

    .line 340
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mIcmpChecks:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2a
    :goto_2a
    return-void
.end method

.method private getAddressWithScopeIdIfNecessary(Ljava/net/InetAddress;)Ljava/net/InetAddress;
    .registers 5

    .line 297
    instance-of v0, p1, Ljava/net/Inet6Address;

    if-eqz v0, :cond_38

    invoke-virtual {p1}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mInterfaceIndex:Ljava/lang/Integer;

    if-eqz v0, :cond_38

    .line 303
    :try_start_e
    invoke-virtual {p1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mInterfaceIndex:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v1, 0x0

    .line 302
    invoke-static {v1, v0, p0}, Ljava/net/Inet6Address;->getByAddress(Ljava/lang/String;[BI)Ljava/net/Inet6Address;

    move-result-object p0
    :try_end_1d
    .catch Ljava/net/UnknownHostException; {:try_start_e .. :try_end_1d} :catch_1e

    return-object p0

    :catch_1e
    move-exception p0

    .line 305
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Creating address with scopeId failed("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_38
    return-object p1
.end method

.method private static getHeaderLen(Ljava/net/InetAddress;)I
    .registers 5

    .line 280
    :try_start_0
    invoke-virtual {p0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    .line 286
    instance-of p0, v0, Ljava/net/Inet6Address;
    :try_end_a
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_a} :catch_12

    if-eqz p0, :cond_f

    const/16 p0, 0x30

    return p0

    :cond_f
    const/16 p0, 0x1c

    return p0

    :catch_12
    move-exception v0

    .line 292
    new-instance v1, Ljava/lang/AssertionError;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Create InetAddress fail("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static getInterfaceIndex(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 1

    .line 261
    :try_start_0
    invoke-static {p0}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object p0

    .line 262
    invoke-virtual {p0}, Ljava/net/NetworkInterface;->getIndex()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_c
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_c} :catch_d
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_c} :catch_d

    return-object p0

    :catch_d
    const/4 p0, 0x0

    return-object p0
.end method

.method private getMtuForTarget(Ljava/net/InetAddress;)I
    .registers 7

    .line 357
    const-string v0, "Can\'t get MTU for destination "

    instance-of v1, p1, Ljava/net/Inet4Address;

    if-eqz v1, :cond_9

    sget v1, Landroid/system/OsConstants;->AF_INET:I

    goto :goto_b

    :cond_9
    sget v1, Landroid/system/OsConstants;->AF_INET6:I

    :goto_b
    const/4 v2, 0x0

    .line 360
    :try_start_c
    sget v3, Landroid/system/OsConstants;->SOCK_DGRAM:I

    const/4 v4, 0x0

    invoke-static {v1, v3, v4}, Landroid/system/Os;->socket(III)Ljava/io/FileDescriptor;

    move-result-object v2

    .line 361
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mNetwork:Landroid/net/Network;

    invoke-virtual {p0, v2}, Landroid/net/Network;->bindSocket(Ljava/io/FileDescriptor;)V

    .line 362
    invoke-static {v2, p1, v4}, Landroid/system/Os;->connect(Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)V

    .line 363
    sget p0, Landroid/system/OsConstants;->AF_INET:I

    if-ne v1, p0, :cond_2f

    .line 364
    sget p0, Landroid/system/OsConstants;->IPPROTO_IP:I

    const/16 v1, 0xe

    invoke-static {v2, p0, v1}, Landroid/system/Os;->getsockoptInt(Ljava/io/FileDescriptor;II)I

    move-result p0
    :try_end_27
    .catch Landroid/system/ErrnoException; {:try_start_c .. :try_end_27} :catch_2d
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_27} :catch_2d
    .catchall {:try_start_c .. :try_end_27} :catchall_2b

    .line 372
    invoke-static {v2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    return p0

    :catchall_2b
    move-exception p0

    goto :goto_51

    :catch_2d
    move-exception p0

    goto :goto_3b

    .line 366
    :cond_2f
    :try_start_2f
    sget p0, Landroid/system/OsConstants;->IPPROTO_IPV6:I

    const/16 v1, 0x18

    invoke-static {v2, p0, v1}, Landroid/system/Os;->getsockoptInt(Ljava/io/FileDescriptor;II)I

    move-result p0
    :try_end_37
    .catch Landroid/system/ErrnoException; {:try_start_2f .. :try_end_37} :catch_2d
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_37} :catch_2d
    .catchall {:try_start_2f .. :try_end_37} :catchall_2b

    .line 372
    invoke-static {v2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    return p0

    .line 369
    :goto_3b
    :try_start_3b
    const-string v1, "NetworkDiagnostics"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4c
    .catchall {:try_start_3b .. :try_end_4c} :catchall_2b

    .line 372
    invoke-static {v2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    const/4 p0, -0x1

    return p0

    :goto_51
    invoke-static {v2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 373
    throw p0
.end method

.method private static final now()J
    .registers 2

    .line 118
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method private prepareDnsMeasurement(Ljava/net/InetAddress;)V
    .registers 5

    .line 391
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsUdpChecks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 392
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)V

    .line 393
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;

    invoke-direct {v2, p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsUdpCheck;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->thread:Ljava/lang/Thread;

    .line 394
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsUdpChecks:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1e
    return-void
.end method

.method private prepareDnsTlsMeasurement(Ljava/lang/String;Ljava/net/InetAddress;)V
    .registers 6

    .line 403
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)V

    .line 404
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;

    invoke-direct {v2, p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsTlsCheck;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/lang/String;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->thread:Ljava/lang/Thread;

    .line 405
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsTlsChecks:Ljava/util/Map;

    invoke-interface {p0, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private prepareExplicitSourceIcmpMeasurements(Ljava/net/InetAddress;)V
    .registers 11

    .line 377
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/LinkAddress;

    .line 378
    invoke-virtual {v1}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    .line 379
    instance-of v2, v4, Ljava/net/Inet6Address;

    if-eqz v2, :cond_4b

    invoke-virtual {v1}, Landroid/net/LinkAddress;->isGlobalPreferred()Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 380
    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v4, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 381
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mExplicitSourceIcmpChecks:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4b

    .line 382
    new-instance v7, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-direct {v7, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;)V

    .line 383
    new-instance v8, Ljava/lang/Thread;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;

    const/4 v6, 0x0

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$IcmpCheck;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;Ljava/net/InetAddress;Ljava/net/InetAddress;ILandroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;)V

    invoke-direct {v8, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v8, v7, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->thread:Ljava/lang/Thread;

    .line 384
    iget-object p0, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mExplicitSourceIcmpChecks:Ljava/util/Map;

    invoke-interface {p0, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4d

    :cond_4b
    move-object v3, p0

    move-object v5, p1

    :goto_4d
    move-object p0, v3

    move-object p1, v5

    goto :goto_a

    :cond_50
    return-void
.end method

.method private prepareIcmpMeasurements(Ljava/net/InetAddress;)V
    .registers 5

    .line 312
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->getMtuForTarget(Ljava/net/InetAddress;)I

    move-result v0

    if-gtz v0, :cond_c

    .line 315
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mLinkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getMtu()I

    move-result v0

    :cond_c
    if-gtz v0, :cond_10

    const/16 v0, 0x5dc

    :cond_10
    const/4 v1, 0x0

    .line 319
    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->addPayloadIcmpMeasurement(Ljava/net/InetAddress;I)V

    .line 320
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->getHeaderLen(Ljava/net/InetAddress;)I

    move-result v1

    sub-int v2, v0, v1

    .line 322
    invoke-direct {p0, p1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->addPayloadIcmpMeasurement(Ljava/net/InetAddress;I)V

    .line 325
    instance-of v2, p1, Ljava/net/Inet6Address;

    if-eqz v2, :cond_29

    const/16 v2, 0x500

    if-eq v0, v2, :cond_29

    sub-int/2addr v2, v1

    .line 326
    invoke-direct {p0, p1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->addPayloadIcmpMeasurement(Ljava/net/InetAddress;I)V

    :cond_29
    return-void
.end method

.method private static socketAddressToString(Ljava/net/SocketAddress;)Ljava/lang/String;
    .registers 3

    .line 270
    check-cast p0, Ljava/net/InetSocketAddress;

    .line 271
    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    .line 273
    instance-of v1, v0, Ljava/net/Inet6Address;

    if-eqz v1, :cond_d

    const-string v1, "[%s]:%d"

    goto :goto_f

    :cond_d
    const-string v1, "%s:%d"

    .line 274
    :goto_f
    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 272
    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private startMeasurements()V
    .registers 3

    .line 414
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mIcmpChecks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    .line 415
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->thread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_a

    .line 417
    :cond_1c
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mExplicitSourceIcmpChecks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    .line 418
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->thread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_26

    .line 420
    :cond_38
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsUdpChecks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_42
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    .line 421
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->thread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_42

    .line 423
    :cond_54
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsTlsChecks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_5e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_70

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    .line 424
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_5e

    :cond_70
    return-void
.end method

.method private totalMeasurementCount()I
    .registers 3

    .line 409
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mIcmpChecks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mExplicitSourceIcmpChecks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsUdpChecks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    add-int/2addr v0, v1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsTlsChecks:Ljava/util/Map;

    .line 410
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 6

    .line 490
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetworkDiagnostics:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 491
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_35

    .line 495
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WARNING: countdown wait incomplete: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " unfinished measurements"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 499
    :cond_35
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 502
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->getMeasurements()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_40
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    .line 503
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->checkSucceeded()Z

    move-result v1

    if-eqz v1, :cond_55

    const-string v1, "."

    goto :goto_57

    :cond_55
    const-string v1, "F"

    .line 504
    :goto_57
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_40

    .line 507
    :cond_73
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    return-void
.end method

.method public getMeasurements()Ljava/util/List;
    .registers 5

    .line 438
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->totalMeasurementCount()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 441
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mIcmpChecks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 442
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    instance-of v3, v3, Ljava/net/Inet4Address;

    if-eqz v3, :cond_13

    .line 443
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 447
    :cond_35
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mExplicitSourceIcmpChecks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3f
    :goto_3f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_61

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 448
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    instance-of v3, v3, Ljava/net/Inet4Address;

    if-eqz v3, :cond_3f

    .line 449
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 452
    :cond_61
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsUdpChecks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6b
    :goto_6b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_89

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 453
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/net/Inet4Address;

    if-eqz v3, :cond_6b

    .line 454
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6b

    .line 457
    :cond_89
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsTlsChecks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_93
    :goto_93
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 458
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/net/Inet4Address;

    if-eqz v3, :cond_93

    .line 459
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_93

    .line 464
    :cond_b1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mIcmpChecks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_bb
    :goto_bb
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_dd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 465
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    instance-of v3, v3, Ljava/net/Inet6Address;

    if-eqz v3, :cond_bb

    .line 466
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_bb

    .line 470
    :cond_dd
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mExplicitSourceIcmpChecks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e7
    :goto_e7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_109

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 471
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    instance-of v3, v3, Ljava/net/Inet6Address;

    if-eqz v3, :cond_e7

    .line 472
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e7

    .line 475
    :cond_109
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsUdpChecks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_113
    :goto_113
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_131

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 476
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/net/Inet6Address;

    if-eqz v3, :cond_113

    .line 477
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_113

    .line 480
    :cond_131
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDnsTlsChecks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_13b
    :goto_13b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_159

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 481
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/net/Inet6Address;

    if-eqz v2, :cond_13b

    .line 482
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$Measurement;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13b

    :cond_159
    return-object v0
.end method

.method public waitForMeasurements()V
    .registers 6

    .line 430
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->mDeadlineTime:J

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;->now()J

    move-result-wide v3

    sub-long/2addr v1, v3

    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_e
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_e} :catch_e

    :catch_e
    return-void
.end method
