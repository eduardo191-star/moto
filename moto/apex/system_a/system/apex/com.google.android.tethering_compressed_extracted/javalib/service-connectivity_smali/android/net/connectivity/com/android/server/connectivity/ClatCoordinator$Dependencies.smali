.class public abstract Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;
.super Ljava/lang/Object;
.source "ClatCoordinator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addAnycastSetsockopt(Ljava/io/FileDescriptor;Ljava/lang/String;I)V
    .registers 4

    .line 221
    invoke-static {p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_addAnycastSetsockopt(Ljava/io/FileDescriptor;Ljava/lang/String;I)V

    return-void
.end method

.method public adoptFd(I)Landroid/os/ParcelFileDescriptor;
    .registers 2

    .line 158
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    return-object p0
.end method

.method public configurePacketSocket(Ljava/io/FileDescriptor;Ljava/lang/String;I)V
    .registers 4

    .line 229
    invoke-static {p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_configurePacketSocket(Ljava/io/FileDescriptor;Ljava/lang/String;I)V

    return-void
.end method

.method public createTunInterface(Ljava/lang/String;)I
    .registers 2

    .line 173
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_createTunInterface(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public detectMtu(Ljava/lang/String;II)I
    .registers 4

    .line 199
    invoke-static {p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_detectMtu(Ljava/lang/String;II)I

    move-result p0

    return p0
.end method

.method public generateIpv6Address(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 191
    invoke-static {p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_generateIpv6Address(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getBpfCookieTagMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 4

    .line 286
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_cookie_tag_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;

    invoke-direct {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p0

    :catch_c
    move-exception p0

    .line 289
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot open cookie tag map: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getBpfEgress4Map()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 4

    .line 273
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$sfgetCLAT_EGRESS4_MAP_PATH()Ljava/lang/String;

    move-result-object v0

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;

    invoke-direct {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    :try_end_d
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    move-exception p0

    .line 276
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot create egress4 map: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getBpfIngress6Map()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 4

    .line 260
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$sfgetCLAT_INGRESS6_MAP_PATH()Ljava/lang/String;

    move-result-object v0

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;

    invoke-direct {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    :try_end_d
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    move-exception p0

    .line 263
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot create ingress6 map: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getInterfaceIndex(Ljava/lang/String;)I
    .registers 2

    .line 165
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;->getByName(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 166
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;->index:I

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public abstract getNetd()Landroid/net/connectivity/android/net/INetd;
.end method

.method public getSocketCookie(Ljava/io/FileDescriptor;)J
    .registers 2

    .line 252
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_getSocketCookie(Ljava/io/FileDescriptor;)J

    move-result-wide p0

    return-wide p0
.end method

.method public isEthernet(Ljava/lang/String;)Z
    .registers 2

    .line 296
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/TcUtils;->isEthernet(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public openPacketSocket()I
    .registers 1

    .line 206
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_openPacketSocket()I

    move-result p0

    return p0
.end method

.method public openRawSocket6(I)I
    .registers 2

    .line 213
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_openRawSocket6(I)I

    move-result p0

    return p0
.end method

.method public selectIpv4Address(Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 182
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_selectIpv4Address(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public startClatd(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 8

    .line 238
    invoke-static/range {p1 .. p7}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_startClatd(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public stopClatd(I)V
    .registers 2

    .line 245
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->-$$Nest$smnative_stopClatd(I)V

    return-void
.end method

.method public tcFilterAddDevBpf(IZSSLjava/lang/String;)V
    .registers 6

    .line 307
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/connectivity/com/android/net/module/util/TcUtils;->tcFilterAddDevBpf(IZSSLjava/lang/String;)V

    return-void
.end method

.method public tcFilterDelDev(IZSS)V
    .registers 5

    .line 313
    invoke-static {p1, p2, p3, p4}, Landroid/net/connectivity/com/android/net/module/util/TcUtils;->tcFilterDelDev(IZSS)V

    return-void
.end method

.method public tcQdiscAddDevClsact(I)V
    .registers 2

    .line 301
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/TcUtils;->tcQdiscAddDevClsact(I)V

    return-void
.end method
