.class public Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.source "NduseroptMessage.java"


# instance fields
.field public final family:B

.field public final icmp_code:B

.field public final icmp_type:B

.field public final ifindex:I

.field public final option:Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;

.field public final opts_len:I

.field public final srcaddr:Ljava/net/InetAddress;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;BIIBBLandroid/net/connectivity/com/android/net/module/util/netlink/NdOption;Ljava/net/InetAddress;)V
    .registers 9

    .line 71
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 72
    iput-byte p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->family:B

    .line 73
    iput p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->opts_len:I

    .line 74
    iput p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->ifindex:I

    .line 75
    iput-byte p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->icmp_type:B

    .line 76
    iput-byte p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->icmp_code:B

    .line 77
    iput-object p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->option:Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;

    .line 78
    iput-object p8, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->srcaddr:Ljava/net/InetAddress;

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)V
    .registers 8

    .line 83
    const-string v0, "ND option extends past end of buffer"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 86
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 87
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    .line 88
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    iput-byte v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->family:B

    .line 89
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    .line 90
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    invoke-static {v2}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v2

    iput v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->opts_len:I

    .line 91
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    iput v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->ifindex:I

    .line 92
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    iput-byte v4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->icmp_type:B

    .line 93
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    iput-byte v4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->icmp_code:B

    .line 94
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/lit8 v4, v4, 0x6

    invoke-virtual {p2, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 104
    sget-object v4, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 106
    :try_start_43
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 107
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 108
    invoke-static {v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;

    move-result-object v4

    iput-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->option:Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;
    :try_end_50
    .catchall {:try_start_43 .. :try_end_50} :catchall_8a

    add-int/lit8 p1, p1, 0x10

    add-int/2addr p1, v2

    .line 113
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    if-ge p1, v2, :cond_85

    .line 116
    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 120
    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p1

    if-eqz p1, :cond_7e

    .line 121
    iget-short p2, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    const/4 v0, 0x1

    if-ne p2, v0, :cond_7e

    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    if-eqz p1, :cond_7e

    .line 124
    sget p2, Landroid/system/OsConstants;->AF_INET6:I

    if-ne v1, p2, :cond_77

    const/4 p2, 0x0

    .line 126
    invoke-static {p2, p1, v3}, Ljava/net/Inet6Address;->getByAddress(Ljava/lang/String;[BI)Ljava/net/Inet6Address;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->srcaddr:Ljava/net/InetAddress;

    return-void

    .line 128
    :cond_77
    invoke-static {p1}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->srcaddr:Ljava/net/InetAddress;

    return-void

    .line 122
    :cond_7e
    const-string p0, "Invalid source address in ND useropt"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 114
    :cond_85
    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :catchall_8a
    move-exception v1

    add-int/lit8 p1, p1, 0x10

    .line 112
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->opts_len:I

    add-int/2addr p1, p0

    .line 113
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    if-lt p1, p0, :cond_9b

    .line 114
    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 116
    :cond_9b
    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 117
    throw v1
.end method

.method public static parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_21

    .line 143
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/16 v2, 0x10

    if-ge v1, v2, :cond_c

    goto :goto_21

    .line 144
    :cond_c
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v1

    .line 146
    :try_start_10
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;

    invoke-direct {v2, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)V
    :try_end_15
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_15} :catch_1e
    .catch Ljava/net/UnknownHostException; {:try_start_10 .. :try_end_15} :catch_1e
    .catch Ljava/nio/BufferUnderflowException; {:try_start_10 .. :try_end_15} :catch_1e
    .catchall {:try_start_10 .. :try_end_15} :catchall_19

    .line 153
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-object v2

    :catchall_19
    move-exception p0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 154
    throw p0

    .line 153
    :catch_1e
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    :cond_21
    :goto_21
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 9

    .line 159
    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->family:B

    .line 161
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->opts_len:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->ifindex:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->icmp_type:B

    invoke-static {v0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->icmp_code:B

    .line 162
    invoke-static {v0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->srcaddr:Ljava/net/InetAddress;

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->option:Landroid/net/connectivity/com/android/net/module/util/netlink/NdOption;

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 159
    const-string v0, "Nduseroptmsg(family:%d, opts_len:%d, ifindex:%d, icmp_type:%d, icmp_code:%d, srcaddr: %s, %s)"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
