.class public Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;
.super Ljava/lang/Object;
.source "ClatCoordinator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;,
        Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;
    }
.end annotation


# static fields
.field static final AID_CLAT:I = 0x405

.field private static final CLAT_EGRESS4_MAP_PATH:Ljava/lang/String;

.field private static final CLAT_INGRESS6_MAP_PATH:Ljava/lang/String;

.field static final CLAT_MAX_MTU:I = 0x5f8

.field static final EGRESS:Z = false

.field private static final GOOGLE_DNS_4:Ljava/net/InetAddress;

.field static final INGRESS:Z = true

.field static final INIT_V4ADDR_PREFIX_LEN:I = 0x1d

.field static final INIT_V4ADDR_STRING:Ljava/lang/String; = "192.0.0.4"

.field static final MTU_DELTA:I = 0x1c

.field static final PRIO_CLAT:I = 0x4

.field private static final TAG:Ljava/lang/String; = "ClatCoordinator"


# instance fields
.field private mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

.field private final mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private final mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

.field private final mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private final mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;


# direct methods
.method public static synthetic $r8$lambda$FJWO0BJA4xmKAu47FdHjaGZNmvI(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;)V
    .registers 11

    .line 779
    iget v0, p1, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;->iif:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p1, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;->pfx96:Ljava/net/Inet6Address;

    iget-object v3, p1, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;->local6:Ljava/net/Inet6Address;

    iget-object v4, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;->local4:Ljava/net/Inet4Address;

    iget p1, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;->oif:I

    .line 780
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-wide v6, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;->packets:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    iget-wide p1, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;->bytes:J

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object p1

    .line 779
    const-string p2, "%d %s/96 %s -> %s %d (%d %d)"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GYJ_K-H029SSm9BC2eOHsOmjZvM(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;)V
    .registers 12

    .line 802
    iget v0, p1, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;->iif:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p1, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;->local4:Ljava/net/Inet4Address;

    iget-object v3, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->local6:Ljava/net/Inet6Address;

    iget-object v4, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->pfx96:Ljava/net/Inet6Address;

    iget p1, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->oif:I

    .line 803
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-short p1, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->oifIsEthernet:S

    if-eqz p1, :cond_1a

    const-string p1, "ether"

    :goto_18
    move-object v6, p1

    goto :goto_1d

    :cond_1a
    const-string p1, "rawip"

    goto :goto_18

    :goto_1d
    iget-wide v7, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->packets:J

    .line 804
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iget-wide p1, p2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->bytes:J

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p1

    .line 802
    const-string p2, "%d %s -> %s %s/96 %d %s (%d %d)"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetCLAT_EGRESS4_MAP_PATH()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->CLAT_EGRESS4_MAP_PATH:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetCLAT_INGRESS6_MAP_PATH()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->CLAT_INGRESS6_MAP_PATH:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smnative_addAnycastSetsockopt(Ljava/io/FileDescriptor;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_addAnycastSetsockopt(Ljava/io/FileDescriptor;Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smnative_configurePacketSocket(Ljava/io/FileDescriptor;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_configurePacketSocket(Ljava/io/FileDescriptor;Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smnative_createTunInterface(Ljava/lang/String;)I
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_createTunInterface(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smnative_detectMtu(Ljava/lang/String;II)I
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_detectMtu(Ljava/lang/String;II)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smnative_generateIpv6Address(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_generateIpv6Address(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smnative_getSocketCookie(Ljava/io/FileDescriptor;)J
    .registers 3

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_getSocketCookie(Ljava/io/FileDescriptor;)J

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$smnative_openPacketSocket()I
    .registers 1

    .line 0
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_openPacketSocket()I

    move-result v0

    return v0
.end method

.method static bridge synthetic -$$Nest$smnative_openRawSocket6(I)I
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_openRawSocket6(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smnative_selectIpv4Address(Ljava/lang/String;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_selectIpv4Address(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smnative_startClatd(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 7

    .line 0
    invoke-static/range {p0 .. p6}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_startClatd(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smnative_stopClatd(I)V
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->native_stopClatd(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 93
    const-string v0, "8.8.8.8"

    invoke-static {v0}, Ljava/net/InetAddress;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->GOOGLE_DNS_4:Ljava/net/InetAddress;

    .line 113
    const-string v0, "egress4"

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->makeMapPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->CLAT_EGRESS4_MAP_PATH:Ljava/lang/String;

    .line 114
    const-string v0, "ingress6"

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->makeMapPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->CLAT_INGRESS6_MAP_PATH:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;)V
    .registers 3

    .line 398
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 138
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    .line 399
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    .line 400
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->getNetd()Landroid/net/connectivity/android/net/INetd;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 401
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->getBpfIngress6Map()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 402
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->getBpfEgress4Map()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 403
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->getBpfCookieTagMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method

.method static adjustMtu(I)I
    .registers 2

    .line 0
    const/16 v0, 0x500

    if-ge p0, v0, :cond_5

    move p0, v0

    :cond_5
    const/16 v0, 0x5f8

    if-le p0, v0, :cond_a

    move p0, v0

    :cond_a
    add-int/lit8 p0, p0, -0x1c

    return p0
.end method

.method private dumpBpfEgress(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 4

    .line 789
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_a

    .line 790
    const-string p0, "No BPF egress4 map"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 795
    :cond_a
    :try_start_a
    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 796
    const-string v0, "<empty>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_18

    :catch_16
    move-exception p0

    goto :goto_2e

    .line 798
    :cond_18
    :goto_18
    const-string v0, "BPF egress map: iif v4Addr -> v6Addr nat64Prefix oif (packets bytes)"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 799
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 800
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    invoke-interface {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->forEach(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    .line 806
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;
    :try_end_2d
    .catch Landroid/system/ErrnoException; {:try_start_a .. :try_end_2d} :catch_16

    return-void

    .line 808
    :goto_2e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error dumping BPF egress4 map: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private dumpBpfIngress(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 4

    .line 766
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_a

    .line 767
    const-string p0, "No BPF ingress6 map"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 772
    :cond_a
    :try_start_a
    invoke-interface {v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 773
    const-string v0, "<empty>"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_18

    :catch_16
    move-exception p0

    goto :goto_2e

    .line 775
    :cond_18
    :goto_18
    const-string v0, "BPF ingress map: iif nat64Prefix v6Addr -> v4Addr oif (packets bytes)"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 776
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 777
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    invoke-interface {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->forEach(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    .line 782
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;
    :try_end_2d
    .catch Landroid/system/ErrnoException; {:try_start_a .. :try_end_2d} :catch_16

    return-void

    .line 784
    :goto_2e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error dumping BPF ingress6 map: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method static getFwmark(I)I
    .registers 2

    .line 0
    const v0, 0xffff

    and-int/2addr p0, v0

    const/high16 v0, 0xf0000

    or-int/2addr p0, v0

    return p0
.end method

.method private isStarted()Z
    .registers 1

    .line 569
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private static makeIngressProgPath(Z)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_5

    .line 125
    const-string p0, "ether"

    goto :goto_7

    :cond_5
    const-string p0, "rawip"

    :goto_7
    const-string v0, "/sys/fs/bpf/net_shared/prog_clatd_schedcls_ingress6_clat_"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static makeMapPath(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/sys/fs/bpf/net_shared/map_clatd_clat_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_map"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private maybeStartBpf(Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;)V
    .registers 27

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 411
    const-string v3, ", "

    const-string v4, "Could not insert entry ("

    const-string v5, "]) egress prio PRIO_CLAT protocol ip failure: "

    const-string v6, "tc filter add dev ("

    const-string v7, ") from ingress map: "

    const-string v8, ") from egress map: "

    const-string v9, "["

    const-string v10, "Could not delete entry ("

    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-eqz v0, :cond_25f

    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v0, :cond_1e

    goto/16 :goto_25f

    .line 415
    :cond_1e
    :try_start_1e
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    iget-object v11, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    invoke-virtual {v0, v11}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->isEthernet(Ljava/lang/String;)Z

    move-result v0
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_26} :catch_24a

    .line 421
    new-instance v11, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;

    iget v12, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    iget-object v13, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4:Ljava/net/Inet4Address;

    invoke-direct {v11, v12, v13}, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;-><init>(ILjava/net/Inet4Address;)V

    .line 422
    new-instance v12, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;

    iget v13, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    iget-object v14, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v6:Ljava/net/Inet6Address;

    iget-object v15, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pfx96:Ljava/net/Inet6Address;

    move-object/from16 v16, v3

    int-to-short v3, v0

    .line 423
    invoke-direct {v12, v13, v14, v15, v3}, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;-><init>(ILjava/net/Inet6Address;Ljava/net/Inet6Address;S)V

    .line 425
    :try_start_3d
    iget-object v3, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v3, v11, v12}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->insertEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_42
    .catch Landroid/system/ErrnoException; {:try_start_3d .. :try_end_42} :catch_227
    .catch Ljava/lang/IllegalStateException; {:try_start_3d .. :try_end_42} :catch_227

    .line 432
    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;

    iget v12, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    iget-object v13, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pfx96:Ljava/net/Inet6Address;

    iget-object v14, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v6:Ljava/net/Inet6Address;

    invoke-direct {v3, v12, v13, v14}, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;-><init>(ILjava/net/Inet6Address;Ljava/net/Inet6Address;)V

    .line 434
    new-instance v12, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;

    iget v13, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    iget-object v14, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4:Ljava/net/Inet4Address;

    invoke-direct {v12, v13, v14}, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;-><init>(ILjava/net/Inet4Address;)V

    .line 437
    :try_start_56
    iget-object v13, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v13, v3, v12}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->insertEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_5b
    .catch Landroid/system/ErrnoException; {:try_start_56 .. :try_end_5b} :catch_1e6
    .catch Ljava/lang/IllegalStateException; {:try_start_56 .. :try_end_5b} :catch_1e6

    .line 454
    :try_start_5b
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    iget v12, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    invoke-virtual {v4, v12}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->tcQdiscAddDevClsact(I)V
    :try_end_62
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_62} :catch_181

    .line 475
    :try_start_62
    iget-object v13, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    iget v14, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    sget v4, Landroid/system/OsConstants;->ETH_P_IP:I

    int-to-short v4, v4

    const-string v18, "/sys/fs/bpf/net_shared/prog_clatd_schedcls_egress4_clat_rawip"

    const/4 v15, 0x0

    const/16 v16, 0x4

    move/from16 v17, v4

    invoke-virtual/range {v13 .. v18}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->tcFilterAddDevBpf(IZSSLjava/lang/String;)V
    :try_end_73
    .catch Ljava/io/IOException; {:try_start_62 .. :try_end_73} :catch_120

    .line 501
    :try_start_73
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    iget v12, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    sget v13, Landroid/system/OsConstants;->ETH_P_IPV6:I

    int-to-short v13, v13

    .line 502
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->makeIngressProgPath(Z)Ljava/lang/String;

    move-result-object v24

    const/16 v21, 0x1

    const/16 v22, 0x4

    move-object/from16 v19, v4

    move/from16 v20, v12

    move/from16 v23, v13

    .line 501
    invoke-virtual/range {v19 .. v24}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->tcFilterAddDevBpf(IZSSLjava/lang/String;)V
    :try_end_8b
    .catch Ljava/io/IOException; {:try_start_73 .. :try_end_8b} :catch_8c

    return-void

    :catch_8c
    move-exception v0

    .line 504
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "]) ingress prio PRIO_CLAT protocol ipv6 failure: "

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    :try_start_b0
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    iget v4, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    sget v6, Landroid/system/OsConstants;->ETH_P_IP:I

    int-to-short v6, v6

    const/4 v12, 0x0

    const/4 v13, 0x4

    invoke-virtual {v0, v4, v12, v13, v6}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->tcFilterDelDev(IZSS)V
    :try_end_bc
    .catch Ljava/io/IOException; {:try_start_b0 .. :try_end_bc} :catch_bd

    goto :goto_e1

    :catch_bd
    move-exception v0

    .line 514
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v12, "tc filter del dev ("

    invoke-direct {v6, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v12, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4iface:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 518
    :goto_e1
    :try_start_e1
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0, v11}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_e6
    .catch Landroid/system/ErrnoException; {:try_start_e1 .. :try_end_e6} :catch_e7
    .catch Ljava/lang/IllegalStateException; {:try_start_e1 .. :try_end_e6} :catch_e7

    goto :goto_ff

    :catch_e7
    move-exception v0

    .line 520
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    :goto_ff
    :try_start_ff
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0, v3}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_104
    .catch Landroid/system/ErrnoException; {:try_start_ff .. :try_end_104} :catch_106
    .catch Ljava/lang/IllegalStateException; {:try_start_ff .. :try_end_104} :catch_106

    goto/16 :goto_25f

    :catch_106
    move-exception v0

    .line 525
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_25f

    :catch_120
    move-exception v0

    .line 478
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4iface:Ljava/lang/String;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    :try_start_142
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0, v11}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_147
    .catch Landroid/system/ErrnoException; {:try_start_142 .. :try_end_147} :catch_148
    .catch Ljava/lang/IllegalStateException; {:try_start_142 .. :try_end_147} :catch_148

    goto :goto_160

    :catch_148
    move-exception v0

    .line 488
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    :goto_160
    :try_start_160
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0, v3}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_165
    .catch Landroid/system/ErrnoException; {:try_start_160 .. :try_end_165} :catch_167
    .catch Ljava/lang/IllegalStateException; {:try_start_160 .. :try_end_165} :catch_167

    goto/16 :goto_25f

    :catch_167
    move-exception v0

    .line 493
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_25f

    :catch_181
    move-exception v0

    .line 456
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "tc qdisc add dev ("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4iface:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]) failure: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    :try_start_1a7
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0, v11}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_1ac
    .catch Landroid/system/ErrnoException; {:try_start_1a7 .. :try_end_1ac} :catch_1ad
    .catch Ljava/lang/IllegalStateException; {:try_start_1a7 .. :try_end_1ac} :catch_1ad

    goto :goto_1c5

    :catch_1ad
    move-exception v0

    .line 461
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    :goto_1c5
    :try_start_1c5
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0, v3}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_1ca
    .catch Landroid/system/ErrnoException; {:try_start_1c5 .. :try_end_1ca} :catch_1cc
    .catch Ljava/lang/IllegalStateException; {:try_start_1c5 .. :try_end_1ca} :catch_1cc

    goto/16 :goto_25f

    :catch_1cc
    move-exception v0

    .line 466
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_25f

    :catch_1e6
    move-exception v0

    .line 439
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v16

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ") ingress map: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 442
    :try_start_208
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v0, v11}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_20d
    .catch Landroid/system/ErrnoException; {:try_start_208 .. :try_end_20d} :catch_20e
    .catch Ljava/lang/IllegalStateException; {:try_start_208 .. :try_end_20d} :catch_20e

    goto :goto_25f

    :catch_20e
    move-exception v0

    .line 444
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25f

    :catch_227
    move-exception v0

    move-object/from16 v3, v16

    .line 427
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ") on egress map: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 417
    :catch_24a
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Fail to call isEthernet for interface "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25f
    :goto_25f
    return-void
.end method

.method private maybeStopBpf(Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;)V
    .registers 11

    .line 713
    const-string v0, "): "

    const-string v1, "Could not delete entry ("

    const-string v2, "["

    const-string v3, "tc filter del dev ("

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-eqz v4, :cond_c3

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez v4, :cond_12

    goto/16 :goto_c3

    :cond_12
    const/4 v4, 0x4

    .line 716
    :try_start_13
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    iget v6, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    sget v7, Landroid/system/OsConstants;->ETH_P_IPV6:I

    int-to-short v7, v7

    const/4 v8, 0x1

    invoke-virtual {v5, v6, v8, v4, v7}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->tcFilterDelDev(IZSS)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1e} :catch_1f

    goto :goto_43

    :catch_1f
    move-exception v5

    .line 718
    sget-object v6, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v8, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "]) ingress prio PRIO_CLAT protocol ipv6 failure: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    :goto_43
    :try_start_43
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    iget v6, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    sget v7, Landroid/system/OsConstants;->ETH_P_IP:I

    int-to-short v7, v7

    const/4 v8, 0x0

    invoke-virtual {v5, v6, v8, v4, v7}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->tcFilterDelDev(IZSS)V
    :try_end_4e
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_4e} :catch_4f

    goto :goto_73

    :catch_4f
    move-exception v4

    .line 725
    sget-object v5, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4iface:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]) egress prio PRIO_CLAT protocol ip failure: "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 732
    :goto_73
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;

    iget v3, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    iget-object v4, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4:Ljava/net/Inet4Address;

    invoke-direct {v2, v3, v4}, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;-><init>(ILjava/net/Inet4Address;)V

    .line 734
    :try_start_7c
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {v3, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_81
    .catch Landroid/system/ErrnoException; {:try_start_7c .. :try_end_81} :catch_82
    .catch Ljava/lang/IllegalStateException; {:try_start_7c .. :try_end_81} :catch_82

    goto :goto_9a

    :catch_82
    move-exception v3

    .line 736
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    :goto_9a
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;

    iget v3, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    iget-object v4, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pfx96:Ljava/net/Inet6Address;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v6:Ljava/net/Inet6Address;

    invoke-direct {v2, v3, v4, p1}, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;-><init>(ILjava/net/Inet6Address;Ljava/net/Inet6Address;)V

    .line 742
    :try_start_a5
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {p0, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_aa
    .catch Landroid/system/ErrnoException; {:try_start_a5 .. :try_end_aa} :catch_ab
    .catch Ljava/lang/IllegalStateException; {:try_start_a5 .. :try_end_aa} :catch_ab

    goto :goto_c3

    :catch_ab
    move-exception p0

    .line 744
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c3
    :goto_c3
    return-void
.end method

.method private static native native_addAnycastSetsockopt(Ljava/io/FileDescriptor;Ljava/lang/String;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native native_configurePacketSocket(Ljava/io/FileDescriptor;Ljava/lang/String;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native native_createTunInterface(Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native native_detectMtu(Ljava/lang/String;II)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native native_generateIpv6Address(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native native_getSocketCookie(Ljava/io/FileDescriptor;)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native native_openPacketSocket()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native native_openRawSocket6(I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native native_selectIpv4Address(Ljava/lang/String;I)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native native_startClatd(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native native_stopClatd(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private tagSocketAsClat(J)V
    .registers 8

    .line 532
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-eqz v0, :cond_50

    .line 539
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    invoke-direct {v0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;-><init>(J)V

    .line 540
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;

    const/16 v2, 0x405

    const-wide/16 v3, 0x0

    invoke-direct {v1, v2, v3, v4}, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;-><init>(IJ)V

    .line 542
    :try_start_12
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->insertEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_17
    .catch Landroid/system/ErrnoException; {:try_start_12 .. :try_end_17} :catch_2b
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_17} :catch_2b

    .line 547
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tag socket cookie "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catch_2b
    move-exception p0

    .line 544
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "Could not insert entry ("

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ") on cookie tag map: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 533
    :cond_50
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cookie tag map is not initialized"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private untagSocket(J)V
    .registers 5

    .line 551
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-eqz v0, :cond_3f

    .line 559
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    invoke-direct {v0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;-><init>(J)V

    .line 561
    :try_start_9
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_e
    .catch Landroid/system/ErrnoException; {:try_start_9 .. :try_end_e} :catch_22
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_e} :catch_22

    .line 565
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "untag socket cookie "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catch_22
    move-exception p0

    .line 563
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Could not delete entry ("

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ") on cookie tag map: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 552
    :cond_3f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cookie tag map is not initialized"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public clatStart(Ljava/lang/String;ILandroid/net/IpPrefix;)Ljava/lang/String;
    .registers 30

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    .line 578
    const-string v13, "Fail to close write socket "

    const-string v14, "Fail to close read socket "

    const-string v15, "Fail to close tun file descriptor "

    const-string v10, "untagSocket cookie "

    const-string v0, "detected ipv4 mtu of "

    const-string v2, "v4-"

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->isStarted()Z

    move-result v4

    if-nez v4, :cond_291

    .line 582
    invoke-virtual/range {p3 .. p3}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v4

    const/16 v5, 0x60

    if-ne v4, v5, :cond_27b

    .line 598
    :try_start_1e
    iget-object v8, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    const-string v9, "192.0.0.4"

    const/16 v11, 0x1d

    invoke-virtual {v8, v9, v11}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->selectIpv4Address(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 600
    invoke-static {v8}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Ljava/net/Inet4Address;

    .line 603
    invoke-static/range {p2 .. p2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->getFwmark(I)I

    move-result v9

    .line 604
    invoke-virtual/range {p3 .. p3}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v12

    invoke-virtual {v12}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v12

    .line 605
    iget-object v5, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    invoke-virtual {v5, v3, v8, v12, v9}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->generateIpv6Address(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 606
    invoke-virtual/range {p3 .. p3}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v17

    check-cast v17, Ljava/net/Inet6Address;

    .line 607
    invoke-static {v5}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v18

    check-cast v18, Ljava/net/Inet6Address;

    .line 616
    iget-object v6, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->openPacketSocket()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v21
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_57} :catch_1fa
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_57} :catch_1fa
    .catch Landroid/os/ServiceSpecificException; {:try_start_1e .. :try_end_57} :catch_1fa
    .catch Ljava/lang/ClassCastException; {:try_start_1e .. :try_end_57} :catch_1fa
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1e .. :try_end_57} :catch_1fa
    .catch Ljava/lang/NullPointerException; {:try_start_1e .. :try_end_57} :catch_1fa
    .catchall {:try_start_1e .. :try_end_57} :catchall_1f4

    .line 621
    :try_start_57
    iget-object v6, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    invoke-virtual {v6, v9}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->openRawSocket6(I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v22
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_57 .. :try_end_61} :catch_1e9
    .catch Landroid/os/RemoteException; {:try_start_57 .. :try_end_61} :catch_1e9
    .catch Landroid/os/ServiceSpecificException; {:try_start_57 .. :try_end_61} :catch_1e9
    .catch Ljava/lang/ClassCastException; {:try_start_57 .. :try_end_61} :catch_1e9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_57 .. :try_end_61} :catch_1e9
    .catch Ljava/lang/NullPointerException; {:try_start_57 .. :try_end_61} :catch_1e9
    .catchall {:try_start_57 .. :try_end_61} :catchall_1e3

    .line 623
    :try_start_61
    iget-object v6, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    invoke-virtual {v6, v3}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->getInterfaceIndex(Ljava/lang/String;)I

    move-result v6
    :try_end_67
    .catch Ljava/io/IOException; {:try_start_61 .. :try_end_67} :catch_1c8
    .catch Landroid/os/RemoteException; {:try_start_61 .. :try_end_67} :catch_1c8
    .catch Landroid/os/ServiceSpecificException; {:try_start_61 .. :try_end_67} :catch_1c8
    .catch Ljava/lang/ClassCastException; {:try_start_61 .. :try_end_67} :catch_1c8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_61 .. :try_end_67} :catch_1c8
    .catch Ljava/lang/NullPointerException; {:try_start_61 .. :try_end_67} :catch_1c8
    .catchall {:try_start_61 .. :try_end_67} :catchall_1a4

    .line 624
    const-string v7, "Fail to get interface index for interface "

    if-eqz v6, :cond_1cc

    .line 629
    :try_start_6b
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_6d} :catch_1c8
    .catch Landroid/os/RemoteException; {:try_start_6b .. :try_end_6d} :catch_1c8
    .catch Landroid/os/ServiceSpecificException; {:try_start_6b .. :try_end_6d} :catch_1c8
    .catch Ljava/lang/ClassCastException; {:try_start_6b .. :try_end_6d} :catch_1c8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6b .. :try_end_6d} :catch_1c8
    .catch Ljava/lang/NullPointerException; {:try_start_6b .. :try_end_6d} :catch_1c8
    .catchall {:try_start_6b .. :try_end_6d} :catchall_1a4

    move-object/from16 v23, v10

    :try_start_6f
    invoke-virtual/range {v22 .. v22}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v10

    invoke-virtual {v4, v10, v5, v6}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->addAnycastSetsockopt(Ljava/io/FileDescriptor;Ljava/lang/String;I)V

    .line 631
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    invoke-virtual/range {v22 .. v22}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v10

    move-object/from16 v24, v11

    invoke-virtual {v4, v10}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->getSocketCookie(Ljava/io/FileDescriptor;)J

    move-result-wide v10
    :try_end_82
    .catch Ljava/io/IOException; {:try_start_6f .. :try_end_82} :catch_1bf
    .catch Landroid/os/RemoteException; {:try_start_6f .. :try_end_82} :catch_1bf
    .catch Landroid/os/ServiceSpecificException; {:try_start_6f .. :try_end_82} :catch_1bf
    .catch Ljava/lang/ClassCastException; {:try_start_6f .. :try_end_82} :catch_1bf
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6f .. :try_end_82} :catch_1bf
    .catch Ljava/lang/NullPointerException; {:try_start_6f .. :try_end_82} :catch_1bf
    .catchall {:try_start_6f .. :try_end_82} :catchall_1a4

    .line 632
    :try_start_82
    invoke-direct {v1, v10, v11}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->tagSocketAsClat(J)V
    :try_end_85
    .catch Ljava/io/IOException; {:try_start_82 .. :try_end_85} :catch_1b7
    .catch Landroid/os/RemoteException; {:try_start_82 .. :try_end_85} :catch_1b7
    .catch Landroid/os/ServiceSpecificException; {:try_start_82 .. :try_end_85} :catch_1b7
    .catch Ljava/lang/ClassCastException; {:try_start_82 .. :try_end_85} :catch_1b7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_82 .. :try_end_85} :catch_1b7
    .catch Ljava/lang/NullPointerException; {:try_start_82 .. :try_end_85} :catch_1b7
    .catchall {:try_start_82 .. :try_end_85} :catchall_1a4

    const/16 v19, 0x1

    .line 635
    :try_start_87
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;
    :try_end_89
    .catch Ljava/io/IOException; {:try_start_87 .. :try_end_89} :catch_1b4
    .catch Landroid/os/RemoteException; {:try_start_87 .. :try_end_89} :catch_1b4
    .catch Landroid/os/ServiceSpecificException; {:try_start_87 .. :try_end_89} :catch_1b4
    .catch Ljava/lang/ClassCastException; {:try_start_87 .. :try_end_89} :catch_1b4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_87 .. :try_end_89} :catch_1b4
    .catch Ljava/lang/NullPointerException; {:try_start_87 .. :try_end_89} :catch_1b4
    .catchall {:try_start_87 .. :try_end_89} :catchall_1a4

    move-wide/from16 p2, v10

    :try_start_8b
    invoke-virtual/range {v21 .. v21}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v10

    invoke-virtual {v4, v10, v5, v6}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->configurePacketSocket(Ljava/io/FileDescriptor;Ljava/lang/String;I)V

    .line 639
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 640
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    invoke-virtual {v2, v10}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->createTunInterface(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v16
    :try_end_a8
    .catch Ljava/io/IOException; {:try_start_8b .. :try_end_a8} :catch_1a9
    .catch Landroid/os/RemoteException; {:try_start_8b .. :try_end_a8} :catch_1a9
    .catch Landroid/os/ServiceSpecificException; {:try_start_8b .. :try_end_a8} :catch_1a9
    .catch Ljava/lang/ClassCastException; {:try_start_8b .. :try_end_a8} :catch_1a9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8b .. :try_end_a8} :catch_1a9
    .catch Ljava/lang/NullPointerException; {:try_start_8b .. :try_end_a8} :catch_1a9
    .catchall {:try_start_8b .. :try_end_a8} :catchall_1a4

    .line 641
    :try_start_a8
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    invoke-virtual {v2, v10}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->getInterfaceIndex(Ljava/lang/String;)I

    move-result v11

    if-eqz v11, :cond_195

    .line 646
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mNetd:Landroid/net/connectivity/android/net/INetd;

    const/4 v4, 0x0

    invoke-interface {v2, v10, v4}, Landroid/net/connectivity/android/net/INetd;->interfaceSetEnableIPv6(Ljava/lang/String;Z)V

    .line 648
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->GOOGLE_DNS_4:Ljava/net/InetAddress;

    .line 649
    invoke-virtual {v4}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v4

    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    .line 648
    invoke-virtual {v2, v12, v4, v9}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->detectMtu(Ljava/lang/String;II)I

    move-result v2

    .line 650
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->adjustMtu(I)I

    move-result v4

    .line 651
    sget-object v7, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " adjusted to "

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v0, v10, v4}, Landroid/net/connectivity/android/net/INetd;->interfaceSetMtu(Ljava/lang/String;I)V

    .line 654
    new-instance v0, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;-><init>()V

    .line 655
    iput-object v10, v0, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->ifName:Ljava/lang/String;

    .line 656
    iput-object v8, v0, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->ipv4Addr:Ljava/lang/String;

    const/16 v2, 0x20

    .line 657
    iput v2, v0, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->prefixLength:I

    .line 658
    const-string v2, ""

    iput-object v2, v0, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->hwAddr:Ljava/lang/String;

    .line 659
    const-string v2, "up"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->flags:[Ljava/lang/String;

    .line 660
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v2, v0}, Landroid/net/connectivity/android/net/INetd;->interfaceSetCfg(Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;)V

    .line 663
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    invoke-virtual/range {v16 .. v16}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    .line 664
    invoke-virtual/range {v21 .. v21}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v9, v5

    invoke-virtual/range {v22 .. v22}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    move v0, v6

    move-object v7, v12

    move-object/from16 v6, p1

    .line 663
    invoke-virtual/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->startClatd(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    move-object/from16 v20, v9

    move-object v5, v10

    move v10, v2

    .line 670
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;
    :try_end_127
    .catch Ljava/io/IOException; {:try_start_a8 .. :try_end_127} :catch_18f
    .catch Landroid/os/RemoteException; {:try_start_a8 .. :try_end_127} :catch_18f
    .catch Landroid/os/ServiceSpecificException; {:try_start_a8 .. :try_end_127} :catch_18f
    .catch Ljava/lang/ClassCastException; {:try_start_a8 .. :try_end_127} :catch_18f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a8 .. :try_end_127} :catch_18f
    .catch Ljava/lang/NullPointerException; {:try_start_a8 .. :try_end_127} :catch_18f
    .catchall {:try_start_a8 .. :try_end_127} :catchall_180

    move-object/from16 v3, p1

    move v4, v0

    move v6, v11

    move-object/from16 v9, v17

    move-object/from16 v8, v18

    move-object/from16 v25, v23

    move-object/from16 v7, v24

    move-wide/from16 v11, p2

    :try_start_135
    invoke-direct/range {v2 .. v12}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/net/Inet4Address;Ljava/net/Inet6Address;Ljava/net/Inet6Address;IJ)V

    iput-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    .line 674
    invoke-direct {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->maybeStartBpf(Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;)V
    :try_end_13d
    .catch Ljava/io/IOException; {:try_start_135 .. :try_end_13d} :catch_186
    .catch Landroid/os/RemoteException; {:try_start_135 .. :try_end_13d} :catch_186
    .catch Landroid/os/ServiceSpecificException; {:try_start_135 .. :try_end_13d} :catch_186
    .catch Ljava/lang/ClassCastException; {:try_start_135 .. :try_end_13d} :catch_186
    .catch Ljava/lang/IllegalArgumentException; {:try_start_135 .. :try_end_13d} :catch_186
    .catch Ljava/lang/NullPointerException; {:try_start_135 .. :try_end_13d} :catch_186
    .catchall {:try_start_135 .. :try_end_13d} :catchall_180

    .line 690
    :try_start_13d
    invoke-virtual/range {v16 .. v16}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_140
    .catch Ljava/io/IOException; {:try_start_13d .. :try_end_140} :catch_141

    goto :goto_153

    :catch_141
    move-exception v0

    .line 692
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    :goto_153
    :try_start_153
    invoke-virtual/range {v21 .. v21}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_156
    .catch Ljava/io/IOException; {:try_start_153 .. :try_end_156} :catch_157

    goto :goto_169

    :catch_157
    move-exception v0

    .line 699
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 704
    :goto_169
    :try_start_169
    invoke-virtual/range {v22 .. v22}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_16c
    .catch Ljava/io/IOException; {:try_start_169 .. :try_end_16c} :catch_16d

    goto :goto_17f

    :catch_16d
    move-exception v0

    .line 706
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_17f
    return-object v20

    :catchall_180
    move-exception v0

    move-object v1, v0

    move-object/from16 v5, v16

    goto/16 :goto_232

    :catch_186
    move-exception v0

    :goto_187
    move-object v2, v0

    move-wide v6, v11

    move-object/from16 v5, v16

    move/from16 v4, v19

    goto/16 :goto_205

    :catch_18f
    move-exception v0

    move-wide/from16 v11, p2

    move-object/from16 v25, v23

    goto :goto_187

    :cond_195
    move-wide/from16 v11, p2

    move-object v5, v10

    move-object/from16 v25, v23

    .line 643
    :try_start_19a
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {v7, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1a4
    .catch Ljava/io/IOException; {:try_start_19a .. :try_end_1a4} :catch_186
    .catch Landroid/os/RemoteException; {:try_start_19a .. :try_end_1a4} :catch_186
    .catch Landroid/os/ServiceSpecificException; {:try_start_19a .. :try_end_1a4} :catch_186
    .catch Ljava/lang/ClassCastException; {:try_start_19a .. :try_end_1a4} :catch_186
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19a .. :try_end_1a4} :catch_186
    .catch Ljava/lang/NullPointerException; {:try_start_19a .. :try_end_1a4} :catch_186
    .catchall {:try_start_19a .. :try_end_1a4} :catchall_180

    :catchall_1a4
    move-exception v0

    move-object v1, v0

    const/4 v5, 0x0

    goto/16 :goto_232

    :catch_1a9
    move-exception v0

    move-wide/from16 v11, p2

    :goto_1ac
    move-object/from16 v25, v23

    move-object v2, v0

    move-wide v6, v11

    move/from16 v4, v19

    :goto_1b2
    const/4 v5, 0x0

    goto :goto_205

    :catch_1b4
    move-exception v0

    move-wide v11, v10

    goto :goto_1ac

    :catch_1b7
    move-exception v0

    move-wide v11, v10

    move-object/from16 v25, v23

    const/4 v4, 0x0

    move-object v2, v0

    move-wide v6, v11

    goto :goto_1b2

    :catch_1bf
    move-exception v0

    move-object/from16 v25, v23

    :goto_1c2
    const/4 v4, 0x0

    :goto_1c3
    move-object v2, v0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    goto :goto_205

    :catch_1c8
    move-exception v0

    move-object/from16 v25, v10

    goto :goto_1c2

    :cond_1cc
    move-object/from16 v25, v10

    const/4 v4, 0x0

    .line 625
    :try_start_1cf
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1e1
    .catch Ljava/io/IOException; {:try_start_1cf .. :try_end_1e1} :catch_1e1
    .catch Landroid/os/RemoteException; {:try_start_1cf .. :try_end_1e1} :catch_1e1
    .catch Landroid/os/ServiceSpecificException; {:try_start_1cf .. :try_end_1e1} :catch_1e1
    .catch Ljava/lang/ClassCastException; {:try_start_1cf .. :try_end_1e1} :catch_1e1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1cf .. :try_end_1e1} :catch_1e1
    .catch Ljava/lang/NullPointerException; {:try_start_1cf .. :try_end_1e1} :catch_1e1
    .catchall {:try_start_1cf .. :try_end_1e1} :catchall_1a4

    :catch_1e1
    move-exception v0

    goto :goto_1c3

    :catchall_1e3
    move-exception v0

    move-object v1, v0

    const/4 v5, 0x0

    :goto_1e6
    const/16 v22, 0x0

    goto :goto_232

    :catch_1e9
    move-exception v0

    move-object/from16 v25, v10

    const/4 v4, 0x0

    move-object v2, v0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    :goto_1f1
    const/16 v22, 0x0

    goto :goto_205

    :catchall_1f4
    move-exception v0

    move-object v1, v0

    const/4 v5, 0x0

    const/16 v21, 0x0

    goto :goto_1e6

    :catch_1fa
    move-exception v0

    move-object/from16 v25, v10

    const/4 v4, 0x0

    move-object v2, v0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/16 v21, 0x0

    goto :goto_1f1

    :goto_205
    if-eqz v4, :cond_22a

    .line 681
    :try_start_207
    invoke-direct {v1, v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->untagSocket(J)V
    :try_end_20a
    .catch Ljava/io/IOException; {:try_start_207 .. :try_end_20a} :catch_20e
    .catchall {:try_start_207 .. :try_end_20a} :catchall_20b

    goto :goto_22a

    :catchall_20b
    move-exception v0

    move-object v1, v0

    goto :goto_232

    :catch_20e
    move-exception v0

    .line 683
    :try_start_20f
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v4, v25

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 686
    :cond_22a
    :goto_22a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to start clat "

    invoke-direct {v0, v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_232
    .catchall {:try_start_20f .. :try_end_232} :catchall_20b

    :goto_232
    if-eqz v5, :cond_24a

    .line 690
    :try_start_234
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_237
    .catch Ljava/io/IOException; {:try_start_234 .. :try_end_237} :catch_238

    goto :goto_24a

    :catch_238
    move-exception v0

    .line 692
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_24a
    :goto_24a
    if-eqz v21, :cond_262

    .line 697
    :try_start_24c
    invoke-virtual/range {v21 .. v21}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_24f
    .catch Ljava/io/IOException; {:try_start_24c .. :try_end_24f} :catch_250

    goto :goto_262

    :catch_250
    move-exception v0

    .line 699
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_262
    :goto_262
    if-eqz v22, :cond_27a

    .line 704
    :try_start_264
    invoke-virtual/range {v22 .. v22}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_267
    .catch Ljava/io/IOException; {:try_start_264 .. :try_end_267} :catch_268

    goto :goto_27a

    :catch_268
    move-exception v0

    .line 706
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    :cond_27a
    :goto_27a
    throw v1

    .line 583
    :cond_27b
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Prefix must be 96 bits long: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v2, p3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 579
    :cond_291
    new-instance v0, Ljava/io/IOException;

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    iget v1, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pid:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Clatd is already running on "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (pid "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public clatStop()V
    .registers 4

    .line 752
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 755
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stopping clatd pid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    iget v2, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " on "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 757
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->maybeStopBpf(Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;)V

    .line 758
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    iget v2, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pid:I

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;->stopClatd(I)V

    .line 759
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    iget-wide v1, v1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->cookie:J

    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->untagSocket(J)V

    .line 761
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "clatd on "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " stopped"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 762
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    return-void

    .line 753
    :cond_5c
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Clatd has not started"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 4

    .line 843
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 844
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CLAT tracker: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 845
    const-string v0, "Forwarding rules:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 846
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 847
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->dumpBpfIngress(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    .line 848
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->dumpBpfEgress(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    .line 849
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    goto :goto_30

    .line 851
    :cond_2b
    const-string p0, "<not started>"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 853
    :goto_30
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    return-void
.end method

.method public dumpRawMap(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Z)V
    .registers 3

    if-eqz p2, :cond_8

    .line 829
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mEgressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpRawMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;)V

    return-void

    .line 831
    :cond_8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mIngressMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpRawMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;)V

    return-void
.end method

.method getClatdTrackerForTesting()Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;
    .registers 1

    .line 862
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;->mClatdTracker:Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    return-object p0
.end method
