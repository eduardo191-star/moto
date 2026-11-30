.class public Landroid/net/connectivity/android/net/QosSocketFilter;
.super Landroid/net/QosFilter;
.source "QosSocketFilter.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private final blacklist mQosSocketInfo:Landroid/net/QosSocketInfo;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 53
    const-class v0, Landroid/net/connectivity/android/net/QosSocketFilter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/net/QosSocketFilter;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/QosSocketInfo;)V
    .registers 3
    .param p1, "qosSocketInfo"    # Landroid/net/QosSocketInfo;

    .line 63
    invoke-direct {p0}, Landroid/net/QosFilter;-><init>()V

    .line 64
    const-string v0, "qosSocketInfo must be non-null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 65
    iput-object p1, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    .line 66
    return-void
.end method

.method private blacklist getLocalAddressFromFileDescriptor()Ljava/net/InetSocketAddress;
    .registers 7

    .line 125
    iget-object v0, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    invoke-virtual {v0}, Landroid/net/QosSocketInfo;->getParcelFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    .line 126
    .local v0, "parcelFileDescriptor":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    .line 130
    .local v1, "fd":Ljava/io/FileDescriptor;
    const/4 v2, 0x0

    :try_start_b
    invoke-static {v1}, Landroid/system/Os;->getsockname(Ljava/io/FileDescriptor;)Ljava/net/SocketAddress;

    move-result-object v3
    :try_end_f
    .catch Landroid/system/ErrnoException; {:try_start_b .. :try_end_f} :catch_19

    .line 134
    .local v3, "address":Ljava/net/SocketAddress;
    nop

    .line 135
    instance-of v4, v3, Ljava/net/InetSocketAddress;

    if-eqz v4, :cond_18

    .line 136
    move-object v2, v3

    check-cast v2, Ljava/net/InetSocketAddress;

    return-object v2

    .line 138
    :cond_18
    return-object v2

    .line 131
    .end local v3    # "address":Ljava/net/SocketAddress;
    :catch_19
    move-exception v3

    .line 132
    .local v3, "e":Landroid/system/ErrnoException;
    sget-object v4, Landroid/net/connectivity/android/net/QosSocketFilter;->TAG:Ljava/lang/String;

    const-string v5, "getAddressFromFileDescriptor: getLocalAddress exception"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 133
    return-object v2
.end method

.method private blacklist getRemoteAddressFromFileDescriptor()Ljava/net/InetSocketAddress;
    .registers 7

    .line 150
    iget-object v0, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    invoke-virtual {v0}, Landroid/net/QosSocketInfo;->getParcelFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    .line 151
    .local v0, "parcelFileDescriptor":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    .line 155
    .local v1, "fd":Ljava/io/FileDescriptor;
    const/4 v2, 0x0

    :try_start_b
    invoke-static {v1}, Landroid/system/Os;->getpeername(Ljava/io/FileDescriptor;)Ljava/net/SocketAddress;

    move-result-object v3
    :try_end_f
    .catch Landroid/system/ErrnoException; {:try_start_b .. :try_end_f} :catch_19

    .line 159
    .local v3, "address":Ljava/net/SocketAddress;
    nop

    .line 160
    instance-of v4, v3, Ljava/net/InetSocketAddress;

    if-eqz v4, :cond_18

    .line 161
    move-object v2, v3

    check-cast v2, Ljava/net/InetSocketAddress;

    return-object v2

    .line 163
    :cond_18
    return-object v2

    .line 156
    .end local v3    # "address":Ljava/net/SocketAddress;
    :catch_19
    move-exception v3

    .line 157
    .local v3, "e":Landroid/system/ErrnoException;
    sget-object v4, Landroid/net/connectivity/android/net/QosSocketFilter;->TAG:Ljava/lang/String;

    const-string v5, "getAddressFromFileDescriptor: getRemoteAddress exception"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 158
    return-object v2
.end method

.method public static blacklist matchesAddress(Ljava/net/InetSocketAddress;Landroid/net/IpPrefix;II)Z
    .registers 5
    .param p0, "filterSocketAddress"    # Ljava/net/InetSocketAddress;
    .param p1, "ipPrefix"    # Landroid/net/IpPrefix;
    .param p2, "startPort"    # I
    .param p3, "endPort"    # I

    .line 257
    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v0

    if-gt p2, v0, :cond_22

    .line 258
    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v0

    if-lt p3, v0, :cond_22

    .line 259
    invoke-virtual {p1}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v0

    if-nez v0, :cond_20

    .line 260
    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/IpPrefix;->contains(Ljava/net/InetAddress;)Z

    move-result v0

    if-eqz v0, :cond_22

    :cond_20
    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    .line 257
    :goto_23
    return v0
.end method


# virtual methods
.method public whitelist getNetwork()Landroid/net/Network;
    .registers 2

    .line 174
    iget-object v0, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    invoke-virtual {v0}, Landroid/net/QosSocketInfo;->getNetwork()Landroid/net/Network;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getQosSocketInfo()Landroid/net/QosSocketInfo;
    .registers 2

    .line 73
    iget-object v0, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    return-object v0
.end method

.method public whitelist matchesLocalAddress(Ljava/net/InetAddress;II)Z
    .registers 6
    .param p1, "address"    # Ljava/net/InetAddress;
    .param p2, "startPort"    # I
    .param p3, "endPort"    # I

    .line 183
    nop

    .line 184
    instance-of v0, p1, Ljava/net/Inet4Address;

    if-eqz v0, :cond_d

    .line 185
    new-instance v0, Landroid/net/IpPrefix;

    const/16 v1, 0x20

    invoke-direct {v0, p1, v1}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    goto :goto_14

    .line 186
    :cond_d
    new-instance v0, Landroid/net/IpPrefix;

    const/16 v1, 0x80

    invoke-direct {v0, p1, v1}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    .line 183
    :goto_14
    invoke-virtual {p0, v0, p2, p3}, Landroid/net/connectivity/android/net/QosSocketFilter;->matchesLocalPrefix(Landroid/net/IpPrefix;II)Z

    move-result v0

    return v0
.end method

.method public whitelist matchesLocalPrefix(Landroid/net/IpPrefix;II)Z
    .registers 5
    .param p1, "ipPrefix"    # Landroid/net/IpPrefix;
    .param p2, "startPort"    # I
    .param p3, "endPort"    # I

    .line 209
    iget-object v0, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    invoke-virtual {v0}, Landroid/net/QosSocketInfo;->getLocalSocketAddress()Ljava/net/InetSocketAddress;

    move-result-object v0

    if-nez v0, :cond_a

    .line 210
    const/4 v0, 0x0

    return v0

    .line 212
    :cond_a
    iget-object v0, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    invoke-virtual {v0}, Landroid/net/QosSocketInfo;->getLocalSocketAddress()Ljava/net/InetSocketAddress;

    move-result-object v0

    invoke-static {v0, p1, p2, p3}, Landroid/net/connectivity/android/net/QosSocketFilter;->matchesAddress(Ljava/net/InetSocketAddress;Landroid/net/IpPrefix;II)Z

    move-result v0

    return v0
.end method

.method public whitelist matchesProtocol(I)Z
    .registers 4
    .param p1, "protocol"    # I

    .line 231
    iget-object v0, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    invoke-virtual {v0}, Landroid/net/QosSocketInfo;->getSocketType()I

    move-result v0

    sget v1, Landroid/system/OsConstants;->SOCK_STREAM:I

    if-ne v0, v1, :cond_e

    sget v0, Landroid/system/OsConstants;->IPPROTO_TCP:I

    if-eq p1, v0, :cond_1c

    :cond_e
    iget-object v0, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    .line 232
    invoke-virtual {v0}, Landroid/net/QosSocketInfo;->getSocketType()I

    move-result v0

    sget v1, Landroid/system/OsConstants;->SOCK_DGRAM:I

    if-ne v0, v1, :cond_1e

    sget v0, Landroid/system/OsConstants;->IPPROTO_UDP:I

    if-ne p1, v0, :cond_1e

    .line 233
    :cond_1c
    const/4 v0, 0x1

    return v0

    .line 235
    :cond_1e
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist matchesRemoteAddress(Ljava/net/InetAddress;II)Z
    .registers 6
    .param p1, "address"    # Ljava/net/InetAddress;
    .param p2, "startPort"    # I
    .param p3, "endPort"    # I

    .line 197
    nop

    .line 198
    instance-of v0, p1, Ljava/net/Inet4Address;

    if-eqz v0, :cond_d

    .line 199
    new-instance v0, Landroid/net/IpPrefix;

    const/16 v1, 0x20

    invoke-direct {v0, p1, v1}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    goto :goto_14

    .line 200
    :cond_d
    new-instance v0, Landroid/net/IpPrefix;

    const/16 v1, 0x80

    invoke-direct {v0, p1, v1}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    .line 197
    :goto_14
    invoke-virtual {p0, v0, p2, p3}, Landroid/net/connectivity/android/net/QosSocketFilter;->matchesRemotePrefix(Landroid/net/IpPrefix;II)Z

    move-result v0

    return v0
.end method

.method public whitelist matchesRemotePrefix(Landroid/net/IpPrefix;II)Z
    .registers 5
    .param p1, "ipPrefix"    # Landroid/net/IpPrefix;
    .param p2, "startPort"    # I
    .param p3, "endPort"    # I

    .line 219
    iget-object v0, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    invoke-virtual {v0}, Landroid/net/QosSocketInfo;->getRemoteSocketAddress()Ljava/net/InetSocketAddress;

    move-result-object v0

    if-nez v0, :cond_a

    .line 220
    const/4 v0, 0x0

    return v0

    .line 222
    :cond_a
    iget-object v0, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    .line 223
    invoke-virtual {v0}, Landroid/net/QosSocketInfo;->getRemoteSocketAddress()Ljava/net/InetSocketAddress;

    move-result-object v0

    .line 222
    invoke-static {v0, p1, p2, p3}, Landroid/net/connectivity/android/net/QosSocketFilter;->matchesAddress(Ljava/net/InetSocketAddress;Landroid/net/IpPrefix;II)Z

    move-result v0

    return v0
.end method

.method public blacklist validate()I
    .registers 4

    .line 92
    invoke-direct {p0}, Landroid/net/connectivity/android/net/QosSocketFilter;->getLocalAddressFromFileDescriptor()Ljava/net/InetSocketAddress;

    move-result-object v0

    .line 94
    .local v0, "sa":Ljava/net/InetSocketAddress;
    if-eqz v0, :cond_45

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v1

    if-nez v1, :cond_17

    goto :goto_45

    .line 98
    :cond_17
    iget-object v1, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    invoke-virtual {v1}, Landroid/net/QosSocketInfo;->getLocalSocketAddress()Ljava/net/InetSocketAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/InetSocketAddress;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    .line 99
    const/4 v1, 0x4

    return v1

    .line 102
    :cond_25
    iget-object v1, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    invoke-virtual {v1}, Landroid/net/QosSocketInfo;->getRemoteSocketAddress()Ljava/net/InetSocketAddress;

    move-result-object v1

    if-eqz v1, :cond_43

    .line 103
    invoke-direct {p0}, Landroid/net/connectivity/android/net/QosSocketFilter;->getRemoteAddressFromFileDescriptor()Ljava/net/InetSocketAddress;

    move-result-object v1

    .line 104
    .local v1, "da":Ljava/net/InetSocketAddress;
    if-nez v1, :cond_35

    .line 105
    const/4 v2, 0x5

    return v2

    .line 108
    :cond_35
    iget-object v2, p0, Landroid/net/connectivity/android/net/QosSocketFilter;->mQosSocketInfo:Landroid/net/QosSocketInfo;

    invoke-virtual {v2}, Landroid/net/QosSocketInfo;->getRemoteSocketAddress()Ljava/net/InetSocketAddress;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/net/InetSocketAddress;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    .line 109
    const/4 v2, 0x6

    return v2

    .line 113
    .end local v1    # "da":Ljava/net/InetSocketAddress;
    :cond_43
    const/4 v1, 0x0

    return v1

    .line 95
    :cond_45
    :goto_45
    const/4 v1, 0x2

    return v1
.end method
