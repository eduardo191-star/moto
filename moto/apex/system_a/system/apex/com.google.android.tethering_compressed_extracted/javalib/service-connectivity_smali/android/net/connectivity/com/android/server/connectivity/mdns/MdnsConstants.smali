.class public abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;
.super Ljava/lang/Object;
.source "MdnsConstants.java"


# static fields
.field public static final IPV4_SOCKET_ADDR:Ljava/net/InetSocketAddress;

.field public static final IPV6_SOCKET_ADDR:Ljava/net/InetSocketAddress;

.field private static mdnsAddress:Ljava/net/InetAddress;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 53
    new-instance v0, Ljava/net/InetSocketAddress;

    .line 54
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->getMdnsIPv6Address()Ljava/net/InetAddress;

    move-result-object v1

    const/16 v2, 0x14e9

    invoke-direct {v0, v1, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->IPV6_SOCKET_ADDR:Ljava/net/InetSocketAddress;

    .line 55
    new-instance v0, Ljava/net/InetSocketAddress;

    .line 56
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->getMdnsIPv4Address()Ljava/net/InetAddress;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->IPV4_SOCKET_ADDR:Ljava/net/InetSocketAddress;

    return-void
.end method

.method public static getMdnsIPv4Address()Ljava/net/InetAddress;
    .registers 2

    .line 62
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;

    monitor-enter v0

    .line 65
    :try_start_3
    const-string v1, "224.0.0.251"

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1
    :try_end_9
    .catch Ljava/net/UnknownHostException; {:try_start_3 .. :try_end_9} :catch_c
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    goto :goto_d

    :catchall_a
    move-exception v1

    goto :goto_11

    :catch_c
    const/4 v1, 0x0

    .line 69
    :goto_d
    :try_start_d
    sput-object v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->mdnsAddress:Ljava/net/InetAddress;

    .line 70
    monitor-exit v0

    return-object v1

    .line 71
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_d .. :try_end_12} :catchall_a

    throw v1
.end method

.method public static getMdnsIPv6Address()Ljava/net/InetAddress;
    .registers 2

    .line 75
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;

    monitor-enter v0

    .line 78
    :try_start_3
    const-string v1, "FF02::FB"

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1
    :try_end_9
    .catch Ljava/net/UnknownHostException; {:try_start_3 .. :try_end_9} :catch_c
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    goto :goto_d

    :catchall_a
    move-exception v1

    goto :goto_11

    :catch_c
    const/4 v1, 0x0

    .line 82
    :goto_d
    :try_start_d
    sput-object v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->mdnsAddress:Ljava/net/InetAddress;

    .line 83
    monitor-exit v0

    return-object v1

    .line 84
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_d .. :try_end_12} :catchall_a

    throw v1
.end method

.method public static getServiceRemovedMessage(I)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_23

    const/4 v0, 0x1

    if-eq p0, v0, :cond_20

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1a

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown service removed reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 102
    :cond_1a
    const-string p0, "TTL expired"

    return-object p0

    .line 101
    :cond_1d
    const-string p0, "Goodbye received"

    return-object p0

    .line 100
    :cond_20
    const-string p0, "Socket destroyed"

    return-object p0

    .line 99
    :cond_23
    const-string p0, "No service removed"

    return-object p0
.end method

.method public static getUtf8Charset()Ljava/nio/charset/Charset;
    .registers 1

    .line 88
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    return-object v0
.end method
