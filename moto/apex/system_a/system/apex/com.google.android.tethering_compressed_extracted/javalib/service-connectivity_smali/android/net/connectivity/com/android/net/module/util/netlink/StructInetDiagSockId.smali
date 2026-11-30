.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;
.super Ljava/lang/Object;
.source "StructInetDiagSockId.java"


# static fields
.field private static final IPV4_PADDING:[B

.field private static final TAG:Ljava/lang/String; = "StructInetDiagSockId"


# instance fields
.field public final cookie:J

.field public final ifIndex:I

.field public final locSocketAddress:Ljava/net/InetSocketAddress;

.field public final remSocketAddress:Ljava/net/InetSocketAddress;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0xc

    .line 61
    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->IPV4_PADDING:[B

    return-void

    :array_a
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
    .end array-data
.end method

.method public constructor <init>(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)V
    .registers 9

    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 69
    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;-><init>(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;IJ)V

    return-void
.end method

.method public constructor <init>(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;IJ)V
    .registers 6

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->locSocketAddress:Ljava/net/InetSocketAddress;

    .line 75
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->remSocketAddress:Ljava/net/InetSocketAddress;

    .line 76
    iput p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->ifIndex:I

    .line 77
    iput-wide p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->cookie:J

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;S)Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;
    .registers 12

    .line 85
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x30

    const/4 v2, 0x0

    if-ge v0, v1, :cond_a

    return-object v2

    .line 89
    :cond_a
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 90
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    .line 91
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    .line 95
    sget v3, Landroid/system/OsConstants;->AF_INET:I

    const-string v4, "Failed to parse address: "

    if-ne p1, v3, :cond_5f

    const/4 p1, 0x4

    .line 96
    new-array v3, p1, [B

    .line 97
    new-array p1, p1, [B

    .line 98
    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 101
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    add-int/lit8 v5, v5, 0xc

    invoke-virtual {p0, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 102
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 103
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    add-int/lit8 v5, v5, 0xc

    invoke-virtual {p0, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 105
    :try_start_42
    invoke-static {v3}, Ljava/net/Inet4Address;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v3

    .line 106
    invoke-static {p1}, Ljava/net/Inet4Address;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p1
    :try_end_4a
    .catch Ljava/net/UnknownHostException; {:try_start_42 .. :try_end_4a} :catch_4b

    goto :goto_78

    :catch_4b
    move-exception v0

    move-object p0, v0

    .line 108
    sget-object p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 111
    :cond_5f
    sget v3, Landroid/system/OsConstants;->AF_INET6:I

    if-ne p1, v3, :cond_ab

    const/16 p1, 0x10

    .line 112
    new-array v3, p1, [B

    .line 113
    new-array p1, p1, [B

    .line 114
    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 115
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 v5, -0x1

    .line 120
    :try_start_70
    invoke-static {v2, v3, v5}, Ljava/net/Inet6Address;->getByAddress(Ljava/lang/String;[BI)Ljava/net/Inet6Address;

    move-result-object v3

    .line 122
    invoke-static {v2, p1, v5}, Ljava/net/Inet6Address;->getByAddress(Ljava/lang/String;[BI)Ljava/net/Inet6Address;

    move-result-object p1
    :try_end_78
    .catch Ljava/net/UnknownHostException; {:try_start_70 .. :try_end_78} :catch_97

    .line 133
    :goto_78
    new-instance v5, Ljava/net/InetSocketAddress;

    invoke-direct {v5, v3, v0}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 134
    new-instance v6, Ljava/net/InetSocketAddress;

    invoke-direct {v6, p1, v1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 136
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 137
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    .line 138
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v8

    .line 139
    new-instance v4, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    invoke-direct/range {v4 .. v9}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;-><init>(Ljava/net/InetSocketAddress;Ljava/net/InetSocketAddress;IJ)V

    return-object v4

    :catch_97
    move-exception v0

    move-object p0, v0

    .line 125
    sget-object p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 129
    :cond_ab
    sget-object p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid address family: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 4

    .line 146
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 147
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->locSocketAddress:Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v0

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 148
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->remSocketAddress:Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v0

    int-to-short v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 149
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->locSocketAddress:Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 150
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->locSocketAddress:Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_35

    .line 151
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->IPV4_PADDING:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 153
    :cond_35
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->remSocketAddress:Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 154
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->remSocketAddress:Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_51

    .line 155
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->IPV4_PADDING:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 157
    :cond_51
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 158
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->ifIndex:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 159
    iget-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->cookie:J

    invoke-virtual {p1, v0, v1}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StructInetDiagSockId{ idiag_sport{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->locSocketAddress:Ljava/net/InetSocketAddress;

    .line 165
    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, idiag_dport{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->remSocketAddress:Ljava/net/InetSocketAddress;

    .line 166
    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, idiag_src{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->locSocketAddress:Ljava/net/InetSocketAddress;

    .line 167
    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, idiag_dst{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->remSocketAddress:Ljava/net/InetSocketAddress;

    .line 168
    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, idiag_if{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->ifIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, idiag_cookie{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->cookie:J

    const-wide/16 v3, -0x1

    cmp-long p0, v1, v3

    if-nez p0, :cond_5c

    const-string p0, "INET_DIAG_NOCOOKIE"

    goto :goto_60

    :cond_5c
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    :goto_60
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
