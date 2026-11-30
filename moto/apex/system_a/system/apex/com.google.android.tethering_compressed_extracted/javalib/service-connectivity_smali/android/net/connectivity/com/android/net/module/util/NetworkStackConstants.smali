.class public abstract Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;
.super Ljava/lang/Object;
.source "NetworkStackConstants.java"


# static fields
.field public static final ALL_DHCP_RELAY_AGENTS_AND_SERVERS:Ljava/net/Inet6Address;

.field public static final CLAT_PREFIX:Landroid/net/IpPrefix;

.field public static final ETHER_BROADCAST:[B

.field public static final IPV4_ADDR_ALL:Ljava/net/Inet4Address;

.field public static final IPV4_ADDR_ALL_HOST_MULTICAST:Ljava/net/Inet4Address;

.field public static final IPV4_ADDR_ANY:Ljava/net/Inet4Address;

.field public static final IPV4_LOCAL_PREFIXES:Ljava/util/List;

.field public static final IPV6_ADDR_ALL_HOSTS_MULTICAST:Ljava/net/Inet6Address;

.field public static final IPV6_ADDR_ALL_NODES_MULTICAST:Ljava/net/Inet6Address;

.field public static final IPV6_ADDR_ALL_ROUTERS_MULTICAST:Ljava/net/Inet6Address;

.field public static final IPV6_ADDR_ANY:Ljava/net/Inet6Address;

.field public static final IPV6_ADDR_NODE_LOCAL_ALL_NODES_MULTICAST:Ljava/net/Inet6Address;

.field public static final MULTICAST_AND_BROADCAST_PREFIXES:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const/4 v0, 0x6

    .line 55
    new-array v0, v0, [B

    fill-array-data v0, :array_ae

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->ETHER_BROADCAST:[B

    const/4 v0, -0x1

    .line 116
    invoke-static {v0, v0, v0, v0}, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->makeInet4Address(BBBB)Ljava/net/Inet4Address;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV4_ADDR_ALL:Ljava/net/Inet4Address;

    const/4 v0, 0x0

    .line 118
    invoke-static {v0, v0, v0, v0}, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->makeInet4Address(BBBB)Ljava/net/Inet4Address;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV4_ADDR_ANY:Ljava/net/Inet4Address;

    const/16 v0, 0x10

    .line 120
    new-array v0, v0, [B

    fill-array-data v0, :array_b6

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->makeInet6Address([B)Ljava/net/Inet6Address;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV6_ADDR_ANY:Ljava/net/Inet6Address;

    .line 125
    const-string v0, "224.0.0.1"

    .line 126
    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet4Address;

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV4_ADDR_ALL_HOST_MULTICAST:Ljava/net/Inet4Address;

    .line 131
    new-instance v0, Landroid/net/IpPrefix;

    const-string v1, "192.0.0.0/29"

    invoke-direct {v0, v1}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->CLAT_PREFIX:Landroid/net/IpPrefix;

    .line 152
    const-string v0, "ff02::1"

    .line 153
    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV6_ADDR_ALL_NODES_MULTICAST:Ljava/net/Inet6Address;

    .line 154
    const-string v0, "ff02::2"

    .line 155
    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV6_ADDR_ALL_ROUTERS_MULTICAST:Ljava/net/Inet6Address;

    .line 156
    const-string v0, "ff02::3"

    .line 157
    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV6_ADDR_ALL_HOSTS_MULTICAST:Ljava/net/Inet6Address;

    .line 158
    const-string v0, "ff01::1"

    .line 159
    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV6_ADDR_NODE_LOCAL_ALL_NODES_MULTICAST:Ljava/net/Inet6Address;

    .line 262
    const-string v0, "ff02::1:2"

    .line 263
    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->ALL_DHCP_RELAY_AGENTS_AND_SERVERS:Ljava/net/Inet6Address;

    .line 359
    new-instance v0, Landroid/net/IpPrefix;

    const-string v1, "169.254.0.0/16"

    invoke-direct {v0, v1}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    new-instance v1, Landroid/net/IpPrefix;

    const-string v2, "100.64.0.0/10"

    invoke-direct {v1, v2}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    new-instance v2, Landroid/net/IpPrefix;

    const-string v3, "10.0.0.0/8"

    invoke-direct {v2, v3}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    new-instance v3, Landroid/net/IpPrefix;

    const-string v4, "172.16.0.0/12"

    invoke-direct {v3, v4}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    new-instance v4, Landroid/net/IpPrefix;

    const-string v5, "192.168.0.0/16"

    invoke-direct {v4, v5}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1, v2, v3, v4}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV4_LOCAL_PREFIXES:Ljava/util/List;

    .line 370
    new-instance v0, Landroid/net/IpPrefix;

    const-string v1, "224.0.0.0/4"

    invoke-direct {v0, v1}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    new-instance v1, Landroid/net/IpPrefix;

    const-string v2, "ff00::/8"

    invoke-direct {v1, v2}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    new-instance v2, Landroid/net/IpPrefix;

    const-string v3, "255.255.255.255/32"

    invoke-direct {v2, v3}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1, v2}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->MULTICAST_AND_BROADCAST_PREFIXES:Ljava/util/List;

    return-void

    nop

    :array_ae
    .array-data 1
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data

    nop

    :array_b6
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method private static makeInet4Address(BBBB)Ljava/net/Inet4Address;
    .registers 6

    const/4 v0, 0x4

    .line 386
    :try_start_1
    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte p0, v0, v1

    const/4 p0, 0x1

    aput-byte p1, v0, p0

    const/4 p0, 0x2

    aput-byte p2, v0, p0

    const/4 p0, 0x3

    aput-byte p3, v0, p0

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p0

    check-cast p0, Ljava/net/Inet4Address;
    :try_end_15
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_15} :catch_16

    return-object p0

    .line 388
    :catch_16
    const-string p0, "addr must be 4 bytes: this should never happen"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static makeInet6Address([B)Ljava/net/Inet6Address;
    .registers 1

    .line 397
    :try_start_0
    invoke-static {p0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p0

    check-cast p0, Ljava/net/Inet6Address;
    :try_end_6
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    .line 399
    :catch_7
    const-string p0, "addr must be 16 bytes: this should never happen"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
