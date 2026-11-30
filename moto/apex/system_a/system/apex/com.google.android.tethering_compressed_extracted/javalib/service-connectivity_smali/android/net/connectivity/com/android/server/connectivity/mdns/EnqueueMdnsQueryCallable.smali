.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;
.super Ljava/lang/Object;
.source "EnqueueMdnsQueryCallable.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# static fields
.field private static final castShellEmulatorMdnsPorts:Ljava/util/List;


# instance fields
.field private final clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

.field private final dependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

.field private final existingServices:Ljava/util/List;

.field private final isQueryWithKnownAnswer:Z

.field private final onlyUseIpv6OnIpv6OnlyNetworks:Z

.field private final packetCreationBuffer:[B

.field private final sendDiscoveryQueries:Z

.field private final serviceTypeLabels:[Ljava/lang/String;

.field private final servicesToResolve:Ljava/util/List;

.field private final sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

.field private final subtypes:Ljava/util/List;

.field private final taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

.field private final weakRequestSender:Ljava/lang/ref/WeakReference;


# direct methods
.method public static synthetic $r8$lambda$_dzAxeBoNfUCkC9078I7xg7aV-k(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;)Z
    .registers 3

    .line 198
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    if-eqz v0, :cond_14

    .line 200
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object p0

    .line 199
    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->castShellEmulatorMdnsPorts:Ljava/util/List;

    .line 53
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConfigs;->castShellEmulatorMdnsPorts()[Ljava/lang/String;

    move-result-object v0

    .line 55
    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_21

    aget-object v3, v0, v2

    .line 57
    :try_start_11
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->castShellEmulatorMdnsPorts:Ljava/util/List;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1e
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_1e} :catch_1e

    :catch_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_21
    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Ljava/lang/String;Ljava/util/Collection;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;ZZLjava/util/Collection;Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;Ljava/util/Collection;Z)V
    .registers 15

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x5dc

    .line 82
    new-array v0, v0, [B

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->packetCreationBuffer:[B

    .line 102
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->weakRequestSender:Ljava/lang/ref/WeakReference;

    .line 103
    const-string p1, "\\."

    invoke-static {p2, p1}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->serviceTypeLabels:[Ljava/lang/String;

    .line 104
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->subtypes:Ljava/util/List;

    .line 105
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    .line 106
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 107
    iput-boolean p6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    .line 108
    iput-boolean p7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sendDiscoveryQueries:Z

    .line 109
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->servicesToResolve:Ljava/util/List;

    .line 110
    iput-object p9, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 111
    iput-object p10, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 112
    iput-object p11, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->dependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    .line 113
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p12}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->existingServices:Ljava/util/List;

    .line 114
    iput-boolean p13, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->isQueryWithKnownAnswer:Z

    return-void
.end method

.method private sendPacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Ljava/net/InetSocketAddress;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)V
    .registers 7

    .line 236
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->dependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->packetCreationBuffer:[B

    iget-boolean v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->isQueryWithKnownAnswer:Z

    invoke-virtual {v0, v1, p3, p2, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;->getDatagramPacketsFromMdnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/net/InetSocketAddress;Z)Ljava/util/List;

    move-result-object p2

    .line 238
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    iget-object p3, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->config:Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;

    iget-boolean p3, p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->expectUnicastResponse:Z

    const/16 v0, 0x21

    if-eqz p3, :cond_2c

    .line 240
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p3, v0, :cond_26

    instance-of p3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    if-eqz p3, :cond_26

    .line 242
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    invoke-virtual {p1, p2, p3, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->sendPacketRequestingUnicastResponse(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V

    return-void

    .line 245
    :cond_26
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    invoke-interface {p1, p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->sendPacketRequestingUnicastResponse(Ljava/util/List;Z)V

    return-void

    .line 249
    :cond_2c
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p3, v0, :cond_3e

    instance-of p3, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    if-eqz p3, :cond_3e

    .line 251
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    .line 252
    invoke-virtual {p1, p2, p3, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->sendPacketRequestingMulticastResponse(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Z)V

    return-void

    .line 255
    :cond_3e
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    invoke-interface {p1, p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;->sendPacketRequestingMulticastResponse(Ljava/util/List;Z)V

    return-void
.end method

.method private sendPacketToIpv4AndIpv6(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)V
    .registers 7

    .line 264
    :try_start_0
    new-instance v0, Ljava/net/InetSocketAddress;

    .line 265
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->getMdnsIPv4Address()Ljava/net/InetAddress;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 264
    invoke-direct {p0, p1, v0, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sendPacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Ljava/net/InetSocketAddress;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c} :catch_d

    goto :goto_15

    :catch_d
    move-exception v0

    .line 267
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v2, "Can\'t send packet to IPv4"

    invoke-virtual {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 270
    :goto_15
    :try_start_15
    new-instance v0, Ljava/net/InetSocketAddress;

    .line 271
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->getMdnsIPv6Address()Ljava/net/InetAddress;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 270
    invoke-direct {p0, p1, v0, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sendPacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Ljava/net/InetSocketAddress;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_21} :catch_22

    goto :goto_2a

    :catch_22
    move-exception p1

    .line 273
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p2, "Can\'t send packet to IPv6"

    invoke-virtual {p0, p2, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2a
    return-void
.end method


# virtual methods
.method public call()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;
    .registers 22

    move-object/from16 v1, p0

    .line 127
    :try_start_2
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->weakRequestSender:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    if-nez v0, :cond_16

    .line 129
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->createFailedQueryResult(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;

    move-result-object v0

    return-object v0

    :catch_13
    move-exception v0

    goto/16 :goto_1a5

    .line 132
    :cond_16
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 133
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->config:Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;

    iget-boolean v3, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->expectUnicastResponse:Z

    .line 134
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->getTransactionId()I

    move-result v7

    .line 135
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 138
    iget-boolean v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sendDiscoveryQueries:Z

    const/4 v6, 0x1

    if-eqz v2, :cond_6d

    .line 140
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    iget-object v8, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->serviceTypeLabels:[Ljava/lang/String;

    invoke-direct {v2, v8, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;Z)V

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->subtypes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 143
    iget-object v9, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->serviceTypeLabels:[Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "_"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->constructFullSubtype([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 145
    new-instance v9, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    invoke-direct {v9, v8, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;Z)V

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3f

    :cond_6b
    move v10, v6

    goto :goto_6e

    :cond_6d
    const/4 v10, 0x0

    .line 150
    :goto_6e
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v8

    .line 151
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->servicesToResolve:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7a
    :goto_7a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_10c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 152
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceName()[Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_8d

    goto :goto_7a

    .line 154
    :cond_8d
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasTextRecord()Z

    move-result v14

    if-eqz v14, :cond_a0

    .line 155
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getTextRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    move-result-object v14

    .line 154
    invoke-static {v14, v8, v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->isRecordRenewalNeeded(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;J)Z

    move-result v14

    if-eqz v14, :cond_9e

    goto :goto_a0

    :cond_9e
    const/4 v14, 0x0

    goto :goto_a1

    :cond_a0
    :goto_a0
    move v14, v6

    .line 156
    :goto_a1
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasServiceRecord()Z

    move-result v15

    if-eqz v15, :cond_b4

    .line 157
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    move-result-object v15

    .line 156
    invoke-static {v15, v8, v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->isRecordRenewalNeeded(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;J)Z

    move-result v15

    if-eqz v15, :cond_b2

    goto :goto_b4

    :cond_b2
    const/4 v15, 0x0

    goto :goto_b5

    :cond_b4
    :goto_b4
    move v15, v6

    .line 158
    :goto_b5
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    if-eqz v15, :cond_c6

    if-eqz v14, :cond_c6

    .line 160
    new-instance v14, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnyRecord;

    invoke-direct {v14, v13, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnyRecord;-><init>([Ljava/lang/String;Z)V

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_101

    :cond_c6
    if-eqz v14, :cond_d0

    .line 163
    new-instance v14, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;

    invoke-direct {v14, v13, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsTextRecord;-><init>([Ljava/lang/String;Z)V

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d0
    if-eqz v15, :cond_db

    .line 166
    new-instance v14, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    invoke-direct {v14, v13, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;-><init>([Ljava/lang/String;Z)V

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_101

    .line 172
    :cond_db
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasInet4AddressRecord()Z

    move-result v13

    if-nez v13, :cond_101

    .line 173
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasInet6AddressRecord()Z

    move-result v13

    if-nez v13, :cond_101

    .line 174
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    move-result-object v13

    invoke-virtual {v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServiceHost()[Ljava/lang/String;

    move-result-object v13

    .line 175
    new-instance v14, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    invoke-direct {v14, v13, v6, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;-><init>([Ljava/lang/String;IZ)V

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    new-instance v14, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;

    const/16 v15, 0x1c

    invoke-direct {v14, v13, v15, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInetAddressRecord;-><init>([Ljava/lang/String;IZ)V

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    :cond_101
    :goto_101
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v13

    if-le v13, v4, :cond_7a

    .line 182
    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7a

    .line 186
    :cond_10c
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_119

    .line 188
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->createFailedQueryResult(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;

    move-result-object v0

    return-object v0

    .line 192
    :cond_119
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 193
    iget-boolean v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sendDiscoveryQueries:Z

    if-eqz v2, :cond_171

    .line 194
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->existingServices:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_128
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_171

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 195
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getPointerRecords()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_128

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    .line 197
    new-instance v12, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable$$ExternalSyntheticLambda0;

    invoke-direct {v12, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;)V

    invoke-static {v5, v12}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/List;Ljava/util/function/Predicate;)Z

    move-result v12

    if-nez v12, :cond_154

    goto :goto_13c

    .line 204
    :cond_154
    new-instance v13, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;

    .line 205
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v14

    .line 206
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getReceiptTime()J

    move-result-wide v15

    .line 207
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getCacheFlush()Z

    move-result v17

    .line 208
    invoke-virtual {v4, v8, v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getRemainingTTL(J)J

    move-result-wide v18

    .line 209
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;->getPointer()[Ljava/lang/String;

    move-result-object v20

    invoke-direct/range {v13 .. v20}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPointerRecord;-><init>([Ljava/lang/String;JZJ[Ljava/lang/String;)V

    .line 204
    invoke-interface {v6, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13c

    .line 214
    :cond_171
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    move v3, v7

    .line 219
    sget-object v7, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v4, 0x0

    move-object v8, v7

    .line 220
    invoke-direct/range {v2 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;-><init>(IILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    const/16 v4, 0x14e9

    .line 221
    invoke-direct {v1, v0, v4, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sendPacketToIpv4AndIpv6(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)V

    .line 222
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->castShellEmulatorMdnsPorts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_186
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_19a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 223
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct {v1, v0, v5, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sendPacketToIpv4AndIpv6(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)V

    goto :goto_186

    .line 225
    :cond_19a
    new-instance v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;

    iget-object v8, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->subtypes:Ljava/util/List;

    iget-object v9, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    move v7, v3

    invoke-direct/range {v6 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;-><init>(ILjava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;ZLjava/util/Collection;)V
    :try_end_1a4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1a4} :catch_13

    return-object v6

    .line 228
    :goto_1a5
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v3, ","

    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->subtypes:Ljava/util/List;

    .line 229
    invoke-static {v3, v4}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 228
    const-string v4, "Failed to create mDNS packet for subtype: %s."

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 230
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->createFailedQueryResult(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 1

    .line 46
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->call()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;

    move-result-object p0

    return-object p0
.end method
