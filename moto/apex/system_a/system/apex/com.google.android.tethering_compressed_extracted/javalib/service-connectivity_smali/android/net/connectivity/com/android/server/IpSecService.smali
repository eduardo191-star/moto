.class public Landroid/net/connectivity/com/android/server/IpSecService;
.super Landroid/net/IIpSecService$Stub;
.source "IpSecService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;,
        Landroid/net/connectivity/com/android/server/IpSecService$UidFdTagger;,
        Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;,
        Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;,
        Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;,
        Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;,
        Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;,
        Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;,
        Landroid/net/connectivity/com/android/server/IpSecService$IResource;,
        Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;,
        Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;,
        Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;,
        Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;
    }
.end annotation


# static fields
.field private static final ADDRESS_FAMILIES:[I

.field private static final DBG:Z

.field private static final IN6ADDR_ANY:Ljava/net/InetAddress;

.field private static final INADDR_ANY:Ljava/net/InetAddress;

.field static final MAX_PORT_BIND_ATTEMPTS:I = 0xa


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;

.field private final mIpSecXfrmCtrl:Landroid/net/connectivity/com/android/server/IpSecXfrmController;

.field final mNetIdRange:Landroid/util/Range;

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;

.field private mNextResourceId:I

.field private mNextTunnelNetId:I

.field private final mTunnelNetIds:Landroid/util/SparseBooleanArray;

.field final mUidFdTagger:Landroid/net/connectivity/com/android/server/IpSecService$UidFdTagger;

.field final mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;


# direct methods
.method public static synthetic $r8$lambda$LmbzDeNiVlJKguSfHXfnlgQahzc(Landroid/net/connectivity/com/android/server/IpSecService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService;->lambda$createTunnelInterface$1(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_PufaKvf58z1zm-YZhpHlgCm9dE(Ljava/io/FileDescriptor;I)V
    .registers 2

    .line 1108
    :try_start_0
    invoke-static {p1}, Landroid/net/TrafficStats;->setThreadStatsUid(I)V

    .line 1109
    invoke-static {p0}, Landroid/net/TrafficStats;->tagFileDescriptor(Ljava/io/FileDescriptor;)V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_a

    .line 1111
    invoke-static {}, Landroid/net/TrafficStats;->clearThreadStatsUid()V

    return-void

    :catchall_a
    move-exception p0

    invoke-static {}, Landroid/net/TrafficStats;->clearThreadStatsUid()V

    .line 1112
    throw p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetd(Landroid/net/connectivity/com/android/server/IpSecService;)Landroid/net/connectivity/android/net/INetd;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetADDRESS_FAMILIES()[I
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/IpSecService;->ADDRESS_FAMILIES:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 103
    const-string v0, "IpSecService"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/net/connectivity/com/android/server/IpSecService;->DBG:Z

    .line 104
    sget v0, Landroid/system/OsConstants;->AF_INET:I

    sget v1, Landroid/system/OsConstants;->AF_INET6:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/IpSecService;->ADDRESS_FAMILIES:[I

    const/4 v0, 0x4

    .line 118
    :try_start_14
    new-array v0, v0, [B

    fill-array-data v0, :array_34

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/IpSecService;->INADDR_ANY:Ljava/net/InetAddress;

    const/16 v0, 0x10

    .line 119
    new-array v0, v0, [B

    fill-array-data v0, :array_3a

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/IpSecService;->IN6ADDR_ANY:Ljava/net/InetAddress;
    :try_end_2c
    .catch Ljava/net/UnknownHostException; {:try_start_14 .. :try_end_2c} :catch_2d

    return-void

    :catch_2d
    move-exception v0

    .line 122
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :array_34
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_3a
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

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1090
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;-><init>()V

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/IpSecService;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;)V
    .registers 4

    .line 1103
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/IpSecService$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/IpSecService;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;Landroid/net/connectivity/com/android/server/IpSecService$UidFdTagger;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;Landroid/net/connectivity/com/android/server/IpSecService$UidFdTagger;)V
    .registers 5

    .line 1118
    invoke-direct {p0}, Landroid/net/IIpSecService$Stub;-><init>()V

    const/4 v0, 0x1

    .line 139
    iput v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextResourceId:I

    .line 498
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    .line 824
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mTunnelNetIds:Landroid/util/SparseBooleanArray;

    .line 825
    invoke-static {}, Landroid/net/ConnectivityManager;->getIpSecNetIdRange()Landroid/util/Range;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetIdRange:Landroid/util/Range;

    .line 826
    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextTunnelNetId:I

    .line 1119
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    .line 1120
    const-string v0, "Missing dependencies."

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mDeps:Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;

    .line 1121
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUidFdTagger:Landroid/net/connectivity/com/android/server/IpSecService$UidFdTagger;

    .line 1122
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;->getIpSecXfrmController()Landroid/net/connectivity/com/android/server/IpSecXfrmController;

    move-result-object p3

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mIpSecXfrmCtrl:Landroid/net/connectivity/com/android/server/IpSecXfrmController;

    .line 1124
    :try_start_37
    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;->getNetdInstance(Landroid/content/Context;)Landroid/net/connectivity/android/net/INetd;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;
    :try_end_3d
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_3d} :catch_3e

    return-void

    :catch_3e
    move-exception p0

    .line 1126
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method private bindToRandomPort(Ljava/io/FileDescriptor;ILjava/net/InetAddress;)I
    .registers 8

    const/16 p0, 0xa

    :goto_2
    if-lez p0, :cond_46

    .line 1237
    :try_start_4
    sget v0, Landroid/system/OsConstants;->SOCK_DGRAM:I

    sget v1, Landroid/system/OsConstants;->IPPROTO_UDP:I

    invoke-static {p2, v0, v1}, Landroid/system/Os;->socket(III)Ljava/io/FileDescriptor;

    move-result-object v0

    const/4 v1, 0x0

    .line 1238
    invoke-static {v0, p3, v1}, Landroid/system/Os;->bind(Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)V

    .line 1239
    invoke-static {v0}, Landroid/system/Os;->getsockname(Ljava/io/FileDescriptor;)Ljava/net/SocketAddress;

    move-result-object v1

    check-cast v1, Ljava/net/InetSocketAddress;

    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v1

    .line 1240
    invoke-static {v0}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    .line 1241
    const-string v0, "IpSecService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Binding to port "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1242
    invoke-static {p1, p3, v1}, Landroid/system/Os;->bind(Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)V
    :try_end_36
    .catch Landroid/system/ErrnoException; {:try_start_4 .. :try_end_36} :catch_37

    return v1

    :catch_37
    move-exception v0

    .line 1246
    iget v1, v0, Landroid/system/ErrnoException;->errno:I

    sget v2, Landroid/system/OsConstants;->EADDRINUSE:I

    if-ne v1, v2, :cond_41

    add-int/lit8 p0, p0, -0x1

    goto :goto_2

    .line 1249
    :cond_41
    invoke-virtual {v0}, Landroid/system/ErrnoException;->rethrowAsIOException()Ljava/io/IOException;

    move-result-object p0

    throw p0

    .line 1252
    :cond_46
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Failed 10 attempts to bind to a port"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private checkDirection(I)V
    .registers 3

    if-eqz p1, :cond_13

    const/4 v0, 0x1

    if-eq p1, v0, :cond_13

    const/4 v0, 0x2

    if-ne p1, v0, :cond_e

    .line 1157
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    return-void

    .line 1160
    :cond_e
    const-string p0, "Invalid Direction: "

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    :cond_13
    return-void
.end method

.method private static checkInetAddress(Ljava/lang/String;)V
    .registers 2

    .line 1135
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 1139
    invoke-static {p0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    .line 1141
    invoke-virtual {v0}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v0

    if-nez v0, :cond_11

    return-void

    .line 1142
    :cond_11
    const-string v0, "Inappropriate wildcard address: "

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/IpSecService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 1136
    :cond_17
    const-string p0, "Unspecified address"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private checkIpSecConfig(Landroid/net/IpSecConfig;)V
    .registers 7

    .line 1617
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v0

    .line 1620
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getEncapType()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3f

    if-eq v1, v2, :cond_21

    const/4 v3, 0x2

    if-ne v1, v3, :cond_17

    goto :goto_21

    .line 1635
    :cond_17
    const-string p0, "Invalid Encap Type: "

    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getEncapType()I

    move-result p1

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;I)V

    return-void

    .line 1626
    :cond_21
    :goto_21
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mEncapSocketRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 1627
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getEncapSocketResourceId()I

    move-result v3

    .line 1626
    invoke-virtual {v1, v3}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;

    .line 1629
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getEncapRemotePort()I

    move-result v3

    if-lez v3, :cond_39

    const v4, 0xffff

    if-gt v3, v4, :cond_39

    goto :goto_40

    .line 1631
    :cond_39
    const-string p0, "Invalid remote UDP port: "

    invoke-static {p0, v3}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void

    :cond_3f
    const/4 v1, 0x0

    .line 1638
    :goto_40
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService;->validateAlgorithms(Landroid/net/IpSecConfig;)V

    .line 1641
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getSpiResourceId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    .line 1644
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->getOwnedByTransform()Z

    move-result v3

    if-nez v3, :cond_e5

    .line 1649
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getDestinationAddress()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_66

    .line 1650
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->getDestinationAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/net/IpSecConfig;->setDestinationAddress(Ljava/lang/String;)V

    .line 1654
    :cond_66
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getDestinationAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->getDestinationAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_df

    .line 1661
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getDestinationAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/IpSecService;->checkInetAddress(Ljava/lang/String;)V

    .line 1664
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getSourceAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/IpSecService;->checkInetAddress(Ljava/lang/String;)V

    .line 1667
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getSourceAddress()Ljava/lang/String;

    move-result-object v0

    .line 1668
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getDestinationAddress()Ljava/lang/String;

    move-result-object v3

    .line 1669
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/IpSecService;->getFamily(Ljava/lang/String;)I

    move-result v4

    .line 1670
    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/IpSecService;->getFamily(Ljava/lang/String;)I

    move-result p0

    if-ne v4, p0, :cond_be

    if-eqz v1, :cond_a3

    .line 1680
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->getFamily()I

    move-result v0

    if-ne v0, p0, :cond_9d

    goto :goto_a3

    .line 1681
    :cond_9d
    const-string p0, "UDP encapsulation socket and destination address families must match"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 1685
    :cond_a3
    :goto_a3
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getMode()I

    move-result p0

    if-eqz p0, :cond_b6

    if-ne p0, v2, :cond_ac

    goto :goto_b6

    .line 1691
    :cond_ac
    const-string p0, "Invalid IpSecTransform.mode: "

    .line 1692
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getMode()I

    move-result p1

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;I)V

    return-void

    :cond_b6
    :goto_b6
    const/4 p0, 0x0

    .line 1695
    invoke-virtual {p1, p0}, Landroid/net/IpSecConfig;->setMarkValue(I)V

    .line 1696
    invoke-virtual {p1, p0}, Landroid/net/IpSecConfig;->setMarkMask(I)V

    return-void

    .line 1672
    :cond_be
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Source address ("

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") and destination address ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") have different address families."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1655
    :cond_df
    const-string p0, "Mismatched remote addresseses."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 1645
    :cond_e5
    const-string p0, "SPI already in use; cannot be used in new Transforms"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private createOrUpdateTransform(Landroid/net/IpSecConfig;ILandroid/net/connectivity/com/android/server/IpSecService$SpiRecord;Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;)V
    .registers 27

    .line 1732
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getEncapType()I

    move-result v18

    const/4 v0, 0x0

    if-eqz v18, :cond_14

    .line 1734
    invoke-virtual/range {p4 .. p4}, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->getPort()I

    move-result v1

    .line 1735
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getEncapRemotePort()I

    move-result v2

    move/from16 v19, v1

    move/from16 v20, v2

    goto :goto_18

    :cond_14
    move/from16 v19, v0

    move/from16 v20, v19

    .line 1738
    :goto_18
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getAuthentication()Landroid/net/IpSecAlgorithm;

    move-result-object v1

    .line 1739
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getEncryption()Landroid/net/IpSecAlgorithm;

    move-result-object v2

    .line 1740
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getAuthenticatedEncryption()Landroid/net/IpSecAlgorithm;

    move-result-object v3

    .line 1743
    const-string v4, ""

    if-nez v2, :cond_32

    if-nez v3, :cond_2d

    .line 1744
    const-string v5, "ecb(cipher_null)"

    goto :goto_2e

    :cond_2d
    move-object v5, v4

    :goto_2e
    move-object v12, v5

    move-object/from16 v5, p0

    goto :goto_37

    .line 1746
    :cond_32
    invoke-virtual {v2}, Landroid/net/IpSecAlgorithm;->getName()Ljava/lang/String;

    move-result-object v5

    goto :goto_2e

    .line 1749
    :goto_37
    iget-object v5, v5, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    move-object v6, v1

    .line 1750
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    move-object v7, v2

    .line 1751
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getMode()I

    move-result v2

    move-object v8, v3

    .line 1752
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getSourceAddress()Ljava/lang/String;

    move-result-object v3

    move-object v9, v4

    .line 1753
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getDestinationAddress()Ljava/lang/String;

    move-result-object v4

    .line 1754
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getNetwork()Landroid/net/Network;

    move-result-object v10

    if-eqz v10, :cond_5c

    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getNetwork()Landroid/net/Network;

    move-result-object v10

    invoke-virtual {v10}, Landroid/net/Network;->getNetId()I

    move-result v10

    goto :goto_5d

    :cond_5c
    move v10, v0

    .line 1755
    :goto_5d
    invoke-virtual/range {p3 .. p3}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->getSpi()I

    move-result v11

    move-object v13, v7

    .line 1756
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getMarkValue()I

    move-result v7

    move-object v14, v8

    .line 1757
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getMarkMask()I

    move-result v8

    if-eqz v6, :cond_72

    .line 1758
    invoke-virtual {v6}, Landroid/net/IpSecAlgorithm;->getName()Ljava/lang/String;

    move-result-object v15

    goto :goto_73

    :cond_72
    move-object v15, v9

    :goto_73
    if-eqz v6, :cond_7c

    .line 1759
    invoke-virtual {v6}, Landroid/net/IpSecAlgorithm;->getKey()[B

    move-result-object v16

    move/from16 p0, v1

    goto :goto_82

    :cond_7c
    move/from16 p0, v1

    new-array v1, v0, [B

    move-object/from16 v16, v1

    :goto_82
    if-eqz v6, :cond_89

    .line 1760
    invoke-virtual {v6}, Landroid/net/IpSecAlgorithm;->getTruncationLengthBits()I

    move-result v1

    goto :goto_8a

    :cond_89
    move v1, v0

    :goto_8a
    if-eqz v13, :cond_91

    .line 1762
    invoke-virtual {v13}, Landroid/net/IpSecAlgorithm;->getKey()[B

    move-result-object v6

    goto :goto_93

    :cond_91
    new-array v6, v0, [B

    :goto_93
    if-eqz v13, :cond_9a

    .line 1763
    invoke-virtual {v13}, Landroid/net/IpSecAlgorithm;->getTruncationLengthBits()I

    move-result v13

    goto :goto_9b

    :cond_9a
    move v13, v0

    :goto_9b
    if-eqz v14, :cond_a1

    .line 1764
    invoke-virtual {v14}, Landroid/net/IpSecAlgorithm;->getName()Ljava/lang/String;

    move-result-object v9

    :cond_a1
    if-eqz v14, :cond_aa

    .line 1765
    invoke-virtual {v14}, Landroid/net/IpSecAlgorithm;->getKey()[B

    move-result-object v17

    move/from16 p2, v1

    goto :goto_b0

    :cond_aa
    move/from16 p2, v1

    new-array v1, v0, [B

    move-object/from16 v17, v1

    :goto_b0
    if-eqz v14, :cond_b6

    .line 1766
    invoke-virtual {v14}, Landroid/net/IpSecAlgorithm;->getTruncationLengthBits()I

    move-result v0

    .line 1770
    :cond_b6
    invoke-virtual/range {p1 .. p1}, Landroid/net/IpSecConfig;->getXfrmInterfaceId()I

    move-result v21

    move-object/from16 v1, v17

    move/from16 v17, v0

    move-object v0, v5

    move v5, v10

    move-object/from16 v10, v16

    move-object/from16 v16, v1

    move-object v1, v15

    move-object v15, v9

    move-object v9, v1

    move/from16 v1, p0

    move v14, v13

    move-object v13, v6

    move v6, v11

    move/from16 v11, p2

    .line 1749
    invoke-interface/range {v0 .. v21}, Landroid/net/connectivity/android/net/INetd;->ipSecAddSecurityAssociation(IILjava/lang/String;Ljava/lang/String;IIIILjava/lang/String;[BILjava/lang/String;[BILjava/lang/String;[BIIIII)V

    return-void
.end method

.method private enforceMigrateFeature()V
    .registers 2

    .line 1721
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.software.ipsec_tunnel_migration"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_f

    return-void

    .line 1722
    :cond_f
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "IPsec Tunnel migration requires PackageManager.FEATURE_IPSEC_TUNNEL_MIGRATION"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private enforceTunnelFeatureAndPermissions(Ljava/lang/String;)V
    .registers 5

    .line 1702
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.software.ipsec_tunnels"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 1707
    const-string v0, "Null calling package cannot create IpSec tunnels"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1712
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/IpSecService;->getAppOpsManager()Landroid/app/AppOpsManager;

    move-result-object v0

    const-string v1, "android:manage_ipsec_tunnels"

    .line 1713
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 1712
    invoke-virtual {v0, v1, v2, p1}, Landroid/app/AppOpsManager;->noteOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_24

    return-void

    .line 1716
    :cond_24
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    const-string p1, "android.permission.MANAGE_IPSEC_TUNNELS"

    const-string v0, "IpSecService"

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1703
    :cond_2e
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "IPsec Tunnel Mode requires PackageManager.FEATURE_IPSEC_TUNNELS"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getAppOpsManager()Landroid/app/AppOpsManager;
    .registers 2

    .line 1095
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    const-string v0, "appops"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AppOpsManager;

    if-eqz p0, :cond_d

    return-object p0

    .line 1096
    :cond_d
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "System Server couldn\'t get AppOps"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getFamily(Ljava/lang/String;)I
    .registers 3

    .line 1602
    sget p0, Landroid/system/OsConstants;->AF_UNSPEC:I

    .line 1603
    invoke-static {p1}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    .line 1604
    instance-of v0, p1, Ljava/net/Inet4Address;

    if-eqz v0, :cond_d

    .line 1605
    sget p0, Landroid/system/OsConstants;->AF_INET:I

    return p0

    .line 1606
    :cond_d
    instance-of p1, p1, Ljava/net/Inet6Address;

    if-eqz p1, :cond_13

    .line 1607
    sget p0, Landroid/system/OsConstants;->AF_INET6:I

    :cond_13
    return p0
.end method

.method private synthetic lambda$createTunnelInterface$1(Ljava/lang/String;)V
    .registers 2

    .line 1404
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->setInterfaceUp(Landroid/net/connectivity/android/net/INetd;Ljava/lang/String;)V

    return-void
.end method

.method private releaseResource(Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;I)V
    .registers 3

    .line 1209
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getRefcountedResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->userRelease()V

    return-void
.end method


# virtual methods
.method public declared-synchronized addAddressToTunnelInterface(ILandroid/net/LinkAddress;Ljava/lang/String;)V
    .registers 5

    monitor-enter p0

    .line 1485
    :try_start_1
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/IpSecService;->enforceTunnelFeatureAndPermissions(Ljava/lang/String;)V

    .line 1486
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p3

    .line 1490
    iget-object p3, p3, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelInterfaceRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 1491
    invoke-virtual {p3, p1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_2d

    .line 1496
    :try_start_16
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->-$$Nest$fgetmInterfaceName(Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;)Ljava/lang/String;

    move-result-object p1

    .line 1498
    invoke-virtual {p2}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    .line 1499
    invoke-virtual {p2}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result p2

    .line 1496
    invoke-interface {p3, p1, v0, p2}, Landroid/net/connectivity/android/net/INetd;->interfaceAddAddress(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_2b} :catch_2f
    .catchall {:try_start_16 .. :try_end_2b} :catchall_2d

    .line 1503
    monitor-exit p0

    return-void

    :catchall_2d
    move-exception p1

    goto :goto_35

    :catch_2f
    move-exception p1

    .line 1501
    :try_start_30
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1

    :goto_35
    monitor-exit p0
    :try_end_36
    .catchall {:try_start_30 .. :try_end_36} :catchall_2d

    throw p1
.end method

.method public declared-synchronized allocateSecurityParameterIndex(Ljava/lang/String;ILandroid/os/IBinder;)Landroid/net/IpSecSpiResponse;
    .registers 15

    const-string v0, "Allocated SPI "

    monitor-enter p0

    .line 1167
    :try_start_3
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/IpSecService;->checkInetAddress(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_88

    if-lez p2, :cond_1a

    const/16 v1, 0x100

    if-lt p2, v1, :cond_d

    goto :goto_1a

    .line 1170
    :cond_d
    :try_start_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "ESP SPI must not be in the range of 0-255."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_15

    :catchall_15
    move-exception v0

    move-object p1, v0

    move-object v4, p0

    goto/16 :goto_a9

    .line 1172
    :cond_1a
    :goto_1a
    :try_start_1a
    const-string v1, "Null Binder passed to allocateSecurityParameterIndex"

    invoke-static {p3, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1174
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1175
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-virtual {v2, v1}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v2

    .line 1176
    iget v5, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextResourceId:I

    add-int/lit8 v3, v5, 0x1

    iput v3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextResourceId:I
    :try_end_2f
    .catchall {:try_start_1a .. :try_end_2f} :catchall_88

    const/4 v9, -0x1

    const/4 v10, 0x0

    .line 1180
    :try_start_31
    iget-object v3, v2, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->isAvailable()Z

    move-result v3
    :try_end_37
    .catch Landroid/os/ServiceSpecificException; {:try_start_31 .. :try_end_37} :catch_91
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_37} :catch_8b
    .catchall {:try_start_31 .. :try_end_37} :catchall_88

    if-nez v3, :cond_49

    .line 1181
    :try_start_39
    new-instance p1, Landroid/net/IpSecSpiResponse;

    const/4 p2, 0x1

    invoke-direct {p1, p2, v9, v10}, Landroid/net/IpSecSpiResponse;-><init>(III)V
    :try_end_3f
    .catch Landroid/os/ServiceSpecificException; {:try_start_39 .. :try_end_3f} :catch_45
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_3f} :catch_41
    .catchall {:try_start_39 .. :try_end_3f} :catchall_15

    monitor-exit p0

    return-object p1

    :catch_41
    move-exception v0

    move-object p1, v0

    move-object v4, p0

    goto :goto_95

    :catch_45
    move-exception v0

    move-object p1, v0

    move-object v4, p0

    goto :goto_9a

    .line 1185
    :cond_49
    :try_start_49
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    const-string v4, ""

    invoke-interface {v3, v1, v4, p1, p2}, Landroid/net/connectivity/android/net/INetd;->ipSecAllocateSpi(ILjava/lang/String;Ljava/lang/String;I)I

    move-result v8
    :try_end_51
    .catch Landroid/os/ServiceSpecificException; {:try_start_49 .. :try_end_51} :catch_91
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_51} :catch_8b
    .catchall {:try_start_49 .. :try_end_51} :catchall_88

    .line 1186
    :try_start_51
    const-string p2, "IpSecService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    iget-object p2, v2, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    new-instance v3, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    const-string v6, ""
    :try_end_6a
    .catch Landroid/os/ServiceSpecificException; {:try_start_51 .. :try_end_6a} :catch_8e
    .catch Landroid/os/RemoteException; {:try_start_51 .. :try_end_6a} :catch_8b
    .catchall {:try_start_51 .. :try_end_6a} :catchall_88

    move-object v4, p0

    move-object v7, p1

    :try_start_6c
    invoke-direct/range {v3 .. v8}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;ILjava/lang/String;Ljava/lang/String;I)V

    new-array p0, v10, [Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    invoke-direct {v0, v4, v3, p3, p0}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;Landroid/net/connectivity/com/android/server/IpSecService$IResource;Landroid/os/IBinder;[Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;)V

    invoke-virtual {p2, v5, v0}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->put(ILandroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;)V
    :try_end_77
    .catch Landroid/os/ServiceSpecificException; {:try_start_6c .. :try_end_77} :catch_84
    .catch Landroid/os/RemoteException; {:try_start_6c .. :try_end_77} :catch_81
    .catchall {:try_start_6c .. :try_end_77} :catchall_7e

    .line 1201
    :try_start_77
    new-instance p0, Landroid/net/IpSecSpiResponse;

    invoke-direct {p0, v10, v5, v8}, Landroid/net/IpSecSpiResponse;-><init>(III)V
    :try_end_7c
    .catchall {:try_start_77 .. :try_end_7c} :catchall_7e

    monitor-exit v4

    return-object p0

    :catchall_7e
    move-exception v0

    :goto_7f
    move-object p1, v0

    goto :goto_a9

    :catch_81
    move-exception v0

    :goto_82
    move-object p1, v0

    goto :goto_95

    :catch_84
    move-exception v0

    :goto_85
    move-object p1, v0

    move v10, v8

    goto :goto_9a

    :catchall_88
    move-exception v0

    move-object v4, p0

    goto :goto_7f

    :catch_8b
    move-exception v0

    move-object v4, p0

    goto :goto_82

    :catch_8e
    move-exception v0

    move-object v4, p0

    goto :goto_85

    :catch_91
    move-exception v0

    move-object v4, p0

    move-object p1, v0

    goto :goto_9a

    .line 1199
    :goto_95
    :try_start_95
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0

    .line 1193
    :goto_9a
    iget p0, p1, Landroid/os/ServiceSpecificException;->errorCode:I

    sget p2, Landroid/system/OsConstants;->ENOENT:I

    if-ne p0, p2, :cond_a8

    .line 1194
    new-instance p0, Landroid/net/IpSecSpiResponse;

    const/4 p1, 0x2

    invoke-direct {p0, p1, v9, v10}, Landroid/net/IpSecSpiResponse;-><init>(III)V
    :try_end_a6
    .catchall {:try_start_95 .. :try_end_a6} :catchall_7e

    monitor-exit v4

    return-object p0

    .line 1197
    :cond_a8
    :try_start_a8
    throw p1

    :goto_a9
    monitor-exit v4
    :try_end_aa
    .catchall {:try_start_a8 .. :try_end_aa} :catchall_7e

    throw p1
.end method

.method public declared-synchronized applyTransportModeTransform(Landroid/os/ParcelFileDescriptor;II)V
    .registers 14

    const-string v1, "applyTransportModeTransform close pfd:"

    const-string v2, "applyTransportModeTransform close pfd:"

    monitor-enter p0

    .line 1927
    :try_start_5
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v5

    .line 1928
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-virtual {v0, v5}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v0

    .line 1929
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/IpSecService;->checkDirection(I)V

    .line 1931
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    invoke-virtual {v0, p3}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object p3

    check-cast p3, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;

    .line 1934
    iget v0, p3, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mPid:I

    invoke-static {}, Landroid/net/IIpSecService$Stub;->getCallingPid()I

    move-result v3

    if-ne v0, v3, :cond_89

    iget v0, p3, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mUid:I

    if-ne v0, v5, :cond_89

    .line 1939
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getConfig()Landroid/net/IpSecConfig;

    move-result-object v0

    .line 1941
    invoke-virtual {v0}, Landroid/net/IpSecConfig;->getMode()I

    move-result v3

    if-nez v3, :cond_32

    const/4 v3, 0x1

    goto :goto_33

    :cond_32
    const/4 v3, 0x0

    :goto_33
    const-string v4, "Transform mode was not Transport mode; cannot be applied to a socket"

    .line 1940
    invoke-static {v3, v4}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_53

    .line 1945
    :try_start_38
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 1949
    invoke-virtual {v0}, Landroid/net/IpSecConfig;->getSourceAddress()Ljava/lang/String;

    move-result-object v7

    .line 1950
    invoke-virtual {v0}, Landroid/net/IpSecConfig;->getDestinationAddress()Ljava/lang/String;

    move-result-object v8

    .line 1951
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getSpiRecord()Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->getSpi()I

    move-result v9
    :try_end_4a
    .catchall {:try_start_38 .. :try_end_4a} :catchall_6e

    move-object v4, p1

    move v6, p2

    .line 1945
    :try_start_4c
    invoke-interface/range {v3 .. v9}, Landroid/net/connectivity/android/net/INetd;->ipSecApplyTransportModeTransform(Landroid/os/ParcelFileDescriptor;IILjava/lang/String;Ljava/lang/String;I)V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_6b

    .line 1961
    :try_start_4f
    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_52} :catch_56
    .catchall {:try_start_4f .. :try_end_52} :catchall_53

    goto :goto_69

    :catchall_53
    move-exception v0

    move-object p1, v0

    goto :goto_91

    :catch_56
    move-exception v0

    move-object p1, v0

    .line 1963
    :try_start_58
    const-string p2, "IpSecService"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_69
    .catchall {:try_start_58 .. :try_end_69} :catchall_53

    .line 1966
    :goto_69
    monitor-exit p0

    return-void

    :catchall_6b
    move-exception v0

    :goto_6c
    move-object p1, v0

    goto :goto_71

    :catchall_6e
    move-exception v0

    move-object v4, p1

    goto :goto_6c

    .line 1961
    :goto_71
    :try_start_71
    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_74
    .catch Ljava/io/IOException; {:try_start_71 .. :try_end_74} :catch_75
    .catchall {:try_start_71 .. :try_end_74} :catchall_53

    goto :goto_88

    :catch_75
    move-exception v0

    move-object p2, v0

    .line 1963
    :try_start_77
    const-string p3, "IpSecService"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1965
    :goto_88
    throw p1

    .line 1935
    :cond_89
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "Only the owner of an IpSec Transform may apply it!"

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_91
    monitor-exit p0
    :try_end_92
    .catchall {:try_start_77 .. :try_end_92} :catchall_53

    throw p1
.end method

.method public declared-synchronized applyTunnelModeTransform(IIILjava/lang/String;)V
    .registers 25

    move-object/from16 v1, p0

    move/from16 v5, p2

    move/from16 v0, p3

    monitor-enter p0

    move-object/from16 v2, p4

    .line 2006
    :try_start_9
    invoke-direct {v1, v2}, Landroid/net/connectivity/com/android/server/IpSecService;->enforceTunnelFeatureAndPermissions(Ljava/lang/String;)V

    .line 2007
    invoke-direct {v1, v5}, Landroid/net/connectivity/com/android/server/IpSecService;->checkDirection(I)V

    .line 2009
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    .line 2010
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v2

    .line 2013
    iget-object v4, v2, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 2014
    invoke-virtual {v4, v0}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;

    .line 2018
    iget-object v4, v2, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelInterfaceRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    move/from16 v6, p1

    .line 2019
    invoke-virtual {v4, v6}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;

    .line 2022
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getConfig()Landroid/net/IpSecConfig;

    move-result-object v13

    .line 2024
    invoke-virtual {v13}, Landroid/net/IpSecConfig;->getMode()I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_39

    move v6, v7

    goto :goto_3a

    :cond_39
    const/4 v6, 0x0

    :goto_3a
    const-string v8, "Transform mode was not Tunnel mode; cannot be applied to a tunnel interface"

    .line 2023
    invoke-static {v6, v8}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 2028
    invoke-virtual {v13}, Landroid/net/IpSecConfig;->getEncapType()I

    move-result v6

    if-eqz v6, :cond_56

    .line 2029
    iget-object v2, v2, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mEncapSocketRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 2030
    invoke-virtual {v13}, Landroid/net/IpSecConfig;->getEncapSocketResourceId()I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;

    :goto_51
    move-object v15, v2

    goto :goto_58

    :catchall_53
    move-exception v0

    goto/16 :goto_125

    :cond_56
    const/4 v2, 0x0

    goto :goto_51

    .line 2032
    :goto_58
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getSpiRecord()Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    move-result-object v2

    if-ne v5, v7, :cond_64

    .line 2036
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->getOkey()I

    move-result v6

    :goto_62
    move v9, v6

    goto :goto_69

    .line 2037
    :cond_64
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->getIkey()I

    move-result v6
    :try_end_68
    .catchall {:try_start_9 .. :try_end_68} :catchall_53

    goto :goto_62

    .line 2043
    :goto_69
    :try_start_69
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->getIfId()I

    move-result v6

    invoke-virtual {v13, v6}, Landroid/net/IpSecConfig;->setXfrmInterfaceId(I)V

    if-ne v5, v7, :cond_82

    .line 2061
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->getUnderlyingNetwork()Landroid/net/Network;

    move-result-object v4

    invoke-virtual {v13, v4}, Landroid/net/IpSecConfig;->setNetwork(Landroid/net/Network;)V

    .line 2065
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->getSpi()I

    move-result v4

    move v8, v4

    goto :goto_83

    :catch_7f
    move-exception v0

    goto/16 :goto_114

    :cond_82
    const/4 v8, 0x0

    .line 2069
    :goto_83
    sget-object v4, Landroid/net/connectivity/com/android/server/IpSecService;->ADDRESS_FAMILIES:[I

    array-length v6, v4

    const/4 v7, 0x0

    :goto_87
    if-ge v7, v6, :cond_c1

    move-object v10, v4

    aget v4, v10, v7

    move-object v11, v2

    .line 2070
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 2074
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getConfig()Landroid/net/IpSecConfig;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/net/IpSecConfig;->getSourceAddress()Ljava/lang/String;

    move-result-object v16

    .line 2075
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getConfig()Landroid/net/IpSecConfig;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/net/IpSecConfig;->getDestinationAddress()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v18, v11

    .line 2079
    invoke-virtual {v13}, Landroid/net/IpSecConfig;->getXfrmInterfaceId()I

    move-result v11

    move-object/from16 v19, v10

    const/4 v10, -0x1

    move-object/from16 v14, v16

    move/from16 v16, v6

    move-object v6, v14

    move-object/from16 v14, v17

    move/from16 v17, v7

    move-object v7, v14

    move-object/from16 v14, v18

    .line 2070
    invoke-interface/range {v2 .. v11}, Landroid/net/connectivity/android/net/INetd;->ipSecUpdateSecurityPolicy(IIILjava/lang/String;Ljava/lang/String;IIII)V

    add-int/lit8 v7, v17, 0x1

    move/from16 v5, p2

    move-object v2, v14

    move/from16 v6, v16

    move-object/from16 v4, v19

    goto :goto_87

    :cond_c1
    move-object v14, v2

    .line 2083
    invoke-direct {v1, v13, v0, v14, v15}, Landroid/net/connectivity/com/android/server/IpSecService;->createOrUpdateTransform(Landroid/net/IpSecConfig;ILandroid/net/connectivity/com/android/server/IpSecService$SpiRecord;Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;)V

    .line 2085
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->isMigrating()Z

    move-result v0

    if-eqz v0, :cond_112

    .line 2086
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "android.software.ipsec_tunnel_migration"

    .line 2087
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e0

    .line 2088
    const-string v0, "IpSecService"

    const-string v2, "Attempted to migrate a transform without FEATURE_IPSEC_TUNNEL_MIGRATION"

    invoke-static {v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2094
    :cond_e0
    sget-object v0, Landroid/net/connectivity/com/android/server/IpSecService;->ADDRESS_FAMILIES:[I

    array-length v11, v0

    const/4 v14, 0x0

    :goto_e4
    if-ge v14, v11, :cond_10f

    aget v4, v0, v14

    .line 2095
    new-instance v2, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    .line 2097
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    .line 2100
    invoke-virtual {v13}, Landroid/net/IpSecConfig;->getSourceAddress()Ljava/lang/String;

    move-result-object v6

    .line 2101
    invoke-virtual {v13}, Landroid/net/IpSecConfig;->getDestinationAddress()Ljava/lang/String;

    move-result-object v7

    .line 2102
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getNewSourceAddress()Ljava/lang/String;

    move-result-object v8

    .line 2103
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getNewDestinationAddress()Ljava/lang/String;

    move-result-object v9

    .line 2104
    invoke-virtual {v13}, Landroid/net/IpSecConfig;->getXfrmInterfaceId()I

    move-result v10

    move/from16 v5, p2

    invoke-direct/range {v2 .. v10}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 2106
    iget-object v3, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v3, v2}, Landroid/net/connectivity/android/net/INetd;->ipSecMigrate(Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_e4

    .line 2108
    :cond_10f
    invoke-virtual {v12}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->finishMigration()V
    :try_end_112
    .catch Landroid/os/ServiceSpecificException; {:try_start_69 .. :try_end_112} :catch_7f
    .catchall {:try_start_69 .. :try_end_112} :catchall_53

    .line 2117
    :cond_112
    monitor-exit p0

    return-void

    .line 2111
    :goto_114
    :try_start_114
    iget v2, v0, Landroid/os/ServiceSpecificException;->errorCode:I

    sget v3, Landroid/system/OsConstants;->EINVAL:I

    if-ne v2, v3, :cond_124

    .line 2112
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2114
    :cond_124
    throw v0

    :goto_125
    monitor-exit p0
    :try_end_126
    .catchall {:try_start_114 .. :try_end_126} :catchall_53

    throw v0
.end method

.method public declared-synchronized closeUdpEncapsulationSocket(I)V
    .registers 4

    monitor-enter p0

    .line 1363
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v0

    .line 1364
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mEncapSocketRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/IpSecService;->releaseResource(Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;I)V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 1365
    monitor-exit p0

    return-void

    :catchall_12
    move-exception p1

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p1
.end method

.method public declared-synchronized createTransform(Landroid/net/IpSecConfig;Landroid/os/IBinder;Ljava/lang/String;)Landroid/net/IpSecTransformResponse;
    .registers 12

    monitor-enter p0

    .line 1782
    :try_start_1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1783
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getMode()I

    move-result v0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9c

    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    .line 1784
    :try_start_b
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/IpSecService;->enforceTunnelFeatureAndPermissions(Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_f

    goto :goto_14

    :catchall_f
    move-exception v0

    move-object p1, v0

    move-object v3, p0

    goto/16 :goto_9f

    .line 1786
    :cond_14
    :goto_14
    :try_start_14
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/IpSecService;->checkIpSecConfig(Landroid/net/IpSecConfig;)V

    .line 1787
    const-string p3, "Null Binder passed to createTransform"

    invoke-static {p2, p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1788
    iget v4, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextResourceId:I

    add-int/lit8 p3, v4, 0x1

    iput p3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextResourceId:I

    .line 1790
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p3

    .line 1791
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1793
    iget-object v2, p3, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->isAvailable()Z

    move-result v2
    :try_end_37
    .catchall {:try_start_14 .. :try_end_37} :catchall_9c

    if-nez v2, :cond_40

    .line 1794
    :try_start_39
    new-instance p1, Landroid/net/IpSecTransformResponse;

    invoke-direct {p1, v1}, Landroid/net/IpSecTransformResponse;-><init>(I)V
    :try_end_3e
    .catchall {:try_start_39 .. :try_end_3e} :catchall_f

    monitor-exit p0

    return-object p1

    .line 1798
    :cond_40
    :try_start_40
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getEncapType()I

    move-result v1
    :try_end_44
    .catchall {:try_start_40 .. :try_end_44} :catchall_9c

    if-eqz v1, :cond_5b

    .line 1799
    :try_start_46
    iget-object v1, p3, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mEncapSocketRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 1801
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getEncapSocketResourceId()I

    move-result v2

    .line 1800
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getRefcountedResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    move-result-object v1

    .line 1802
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1803
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->getResource()Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;
    :try_end_59
    .catchall {:try_start_46 .. :try_end_59} :catchall_f

    :goto_59
    move-object v7, v1

    goto :goto_5d

    :cond_5b
    const/4 v1, 0x0

    goto :goto_59

    .line 1806
    :goto_5d
    :try_start_5d
    iget-object v1, p3, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 1807
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getSpiResourceId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getRefcountedResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    move-result-object v1

    .line 1808
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1809
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;->getResource()Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    .line 1811
    invoke-direct {p0, p1, v4, v6, v7}, Landroid/net/connectivity/com/android/server/IpSecService;->createOrUpdateTransform(Landroid/net/IpSecConfig;ILandroid/net/connectivity/com/android/server/IpSecService$SpiRecord;Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;)V

    .line 1814
    iget-object p3, p3, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    new-instance v1, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    new-instance v2, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;
    :try_end_7a
    .catchall {:try_start_5d .. :try_end_7a} :catchall_9c

    move-object v3, p0

    move-object v5, p1

    :try_start_7c
    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;ILandroid/net/IpSecConfig;Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;)V

    .line 1819
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    invoke-direct {v1, v3, v2, p2, p0}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;Landroid/net/connectivity/com/android/server/IpSecService$IResource;Landroid/os/IBinder;[Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;)V

    .line 1814
    invoke-virtual {p3, v4, v1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->put(ILandroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;)V

    .line 1820
    new-instance p0, Landroid/net/IpSecTransformResponse;

    const/4 p1, 0x0

    invoke-direct {p0, p1, v4}, Landroid/net/IpSecTransformResponse;-><init>(II)V
    :try_end_97
    .catchall {:try_start_7c .. :try_end_97} :catchall_99

    monitor-exit v3

    return-object p0

    :catchall_99
    move-exception v0

    :goto_9a
    move-object p1, v0

    goto :goto_9f

    :catchall_9c
    move-exception v0

    move-object v3, p0

    goto :goto_9a

    :goto_9f
    :try_start_9f
    monitor-exit v3
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_99

    throw p1
.end method

.method public declared-synchronized createTunnelInterface(Ljava/lang/String;Ljava/lang/String;Landroid/net/Network;Landroid/os/IBinder;Ljava/lang/String;)Landroid/net/IpSecTunnelInterfaceResponse;
    .registers 28

    move-object/from16 v1, p0

    move-object/from16 v10, p4

    monitor-enter p0

    move-object/from16 v0, p5

    .line 1376
    :try_start_7
    invoke-direct {v1, v0}, Landroid/net/connectivity/com/android/server/IpSecService;->enforceTunnelFeatureAndPermissions(Ljava/lang/String;)V

    .line 1377
    const-string v0, "Null Binder passed to createTunnelInterface"

    invoke-static {v10, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1378
    const-string v0, "No underlying network was specified"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1379
    invoke-static/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/IpSecService;->checkInetAddress(Ljava/lang/String;)V

    .line 1380
    invoke-static/range {p2 .. p2}, Landroid/net/connectivity/com/android/server/IpSecService;->checkInetAddress(Ljava/lang/String;)V

    .line 1385
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v12

    .line 1386
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-virtual {v0, v12}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v0

    .line 1387
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->isAvailable()Z

    move-result v2

    if-nez v2, :cond_39

    .line 1388
    new-instance v0, Landroid/net/IpSecTunnelInterfaceResponse;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/net/IpSecTunnelInterfaceResponse;-><init>(I)V
    :try_end_34
    .catchall {:try_start_7 .. :try_end_34} :catchall_36

    monitor-exit p0

    return-object v0

    :catchall_36
    move-exception v0

    goto/16 :goto_11a

    .line 1391
    :cond_39
    :try_start_39
    iget v2, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mNextResourceId:I

    add-int/lit8 v3, v2, 0x1

    iput v3, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mNextResourceId:I

    .line 1392
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/IpSecService;->reserveNetId()I

    move-result v18

    .line 1393
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/IpSecService;->reserveNetId()I

    move-result v8

    .line 1394
    const-string v3, "%s%d"

    const-string v5, "ipsec"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14
    :try_end_57
    .catchall {:try_start_39 .. :try_end_57} :catchall_36

    .line 1401
    :try_start_57
    iget-object v13, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_57 .. :try_end_59} :catch_b9
    .catchall {:try_start_57 .. :try_end_59} :catchall_b5

    move-object/from16 v15, p1

    move-object/from16 v16, p2

    move/from16 v19, v2

    move/from16 v17, v18

    move/from16 v18, v8

    :try_start_63
    invoke-interface/range {v13 .. v19}, Landroid/net/connectivity/android/net/INetd;->ipSecAddTunnelInterface(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V
    :try_end_66
    .catch Landroid/os/RemoteException; {:try_start_63 .. :try_end_66} :catch_104
    .catchall {:try_start_63 .. :try_end_66} :catchall_100

    move-object v3, v14

    move/from16 v7, v17

    move/from16 v20, v19

    .line 1403
    :try_start_6b
    new-instance v2, Landroid/net/connectivity/com/android/server/IpSecService$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1, v3}, Landroid/net/connectivity/com/android/server/IpSecService$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;Ljava/lang/String;)V

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    .line 1407
    sget-object v2, Landroid/net/connectivity/com/android/server/IpSecService;->ADDRESS_FAMILIES:[I

    array-length v5, v2
    :try_end_76
    .catch Landroid/os/RemoteException; {:try_start_6b .. :try_end_76} :catch_fc
    .catchall {:try_start_6b .. :try_end_76} :catchall_f8

    const/4 v6, 0x0

    move v8, v6

    :goto_78
    if-ge v8, v5, :cond_cd

    :try_start_7a
    aget v13, v2, v8

    .line 1409
    iget-object v11, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    const/16 v17, 0x0

    const/16 v19, -0x1

    const/4 v14, 0x1

    move-object/from16 v15, p1

    move-object/from16 v16, p2

    invoke-interface/range {v11 .. v20}, Landroid/net/connectivity/android/net/INetd;->ipSecAddSecurityPolicy(IIILjava/lang/String;Ljava/lang/String;IIII)V
    :try_end_8a
    .catch Landroid/os/RemoteException; {:try_start_7a .. :try_end_8a} :catch_c9
    .catchall {:try_start_7a .. :try_end_8a} :catchall_c5

    move v9, v8

    move/from16 v8, v18

    .line 1419
    :try_start_8d
    iget-object v11, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;
    :try_end_8f
    .catch Landroid/os/RemoteException; {:try_start_8d .. :try_end_8f} :catch_c1
    .catchall {:try_start_8d .. :try_end_8f} :catchall_bd

    const/16 v17, 0x0

    const/16 v19, -0x1

    const/4 v14, 0x0

    move-object/from16 v16, p1

    move-object/from16 v15, p2

    move/from16 v18, v7

    :try_start_9a
    invoke-interface/range {v11 .. v20}, Landroid/net/connectivity/android/net/INetd;->ipSecAddSecurityPolicy(IIILjava/lang/String;Ljava/lang/String;IIII)V

    .line 1439
    iget-object v11, v1, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    const/16 v17, 0x0

    const/16 v19, -0x1

    const/4 v14, 0x2

    move-object/from16 v16, p1

    move-object/from16 v15, p2

    invoke-interface/range {v11 .. v20}, Landroid/net/connectivity/android/net/INetd;->ipSecAddSecurityPolicy(IIILjava/lang/String;Ljava/lang/String;IIII)V

    add-int/lit8 v7, v9, 0x1

    move/from16 v21, v8

    move v8, v7

    move/from16 v7, v18

    move/from16 v18, v21

    goto :goto_78

    :catchall_b5
    move-exception v0

    move/from16 v7, v18

    goto :goto_108

    :catch_b9
    move-exception v0

    move/from16 v7, v18

    goto :goto_10f

    :catchall_bd
    move-exception v0

    :goto_be
    move/from16 v18, v7

    goto :goto_108

    :catch_c1
    move-exception v0

    :goto_c2
    move/from16 v18, v7

    goto :goto_10f

    :catchall_c5
    move-exception v0

    move/from16 v8, v18

    goto :goto_be

    :catch_c9
    move-exception v0

    move/from16 v8, v18

    goto :goto_c2

    :cond_cd
    move/from16 v8, v18

    move/from16 v18, v7

    .line 1451
    iget-object v11, v0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelInterfaceRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    new-instance v12, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;
    :try_end_d7
    .catch Landroid/os/RemoteException; {:try_start_9a .. :try_end_d7} :catch_b9
    .catchall {:try_start_9a .. :try_end_d7} :catchall_b5

    move/from16 v9, v20

    move-object/from16 v5, p1

    move v13, v6

    move/from16 v7, v18

    move/from16 v2, v20

    move-object/from16 v6, p2

    :try_start_e2
    invoke-direct/range {v0 .. v9}, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;ILjava/lang/String;Landroid/net/Network;Ljava/lang/String;Ljava/lang/String;III)V

    new-array v4, v13, [Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    invoke-direct {v12, v1, v0, v10, v4}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;Landroid/net/connectivity/com/android/server/IpSecService$IResource;Landroid/os/IBinder;[Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;)V

    invoke-virtual {v11, v2, v12}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->put(ILandroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;)V

    .line 1464
    new-instance v0, Landroid/net/IpSecTunnelInterfaceResponse;

    invoke-direct {v0, v13, v2, v3}, Landroid/net/IpSecTunnelInterfaceResponse;-><init>(IILjava/lang/String;)V
    :try_end_f2
    .catch Landroid/os/RemoteException; {:try_start_e2 .. :try_end_f2} :catch_f6
    .catchall {:try_start_e2 .. :try_end_f2} :catchall_f4

    monitor-exit p0

    return-object v0

    :catchall_f4
    move-exception v0

    goto :goto_108

    :catch_f6
    move-exception v0

    goto :goto_10f

    :catchall_f8
    move-exception v0

    :goto_f9
    move/from16 v8, v18

    goto :goto_108

    :catch_fc
    move-exception v0

    :goto_fd
    move/from16 v8, v18

    goto :goto_10f

    :catchall_100
    move-exception v0

    move/from16 v7, v17

    goto :goto_f9

    :catch_104
    move-exception v0

    move/from16 v7, v17

    goto :goto_fd

    .line 1472
    :goto_108
    :try_start_108
    invoke-virtual {v1, v7}, Landroid/net/connectivity/com/android/server/IpSecService;->releaseNetId(I)V

    .line 1473
    invoke-virtual {v1, v8}, Landroid/net/connectivity/com/android/server/IpSecService;->releaseNetId(I)V

    .line 1474
    throw v0

    .line 1467
    :goto_10f
    invoke-virtual {v1, v7}, Landroid/net/connectivity/com/android/server/IpSecService;->releaseNetId(I)V

    .line 1468
    invoke-virtual {v1, v8}, Landroid/net/connectivity/com/android/server/IpSecService;->releaseNetId(I)V

    .line 1469
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    :goto_11a
    monitor-exit p0
    :try_end_11b
    .catchall {:try_start_108 .. :try_end_11b} :catchall_36

    throw v0
.end method

.method public declared-synchronized deleteTransform(I)V
    .registers 4

    monitor-enter p0

    .line 1870
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v0

    .line 1871
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/IpSecService;->releaseResource(Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;I)V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 1872
    monitor-exit p0

    return-void

    :catchall_12
    move-exception p1

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p1
.end method

.method public declared-synchronized deleteTunnelInterface(ILjava/lang/String;)V
    .registers 4

    monitor-enter p0

    .line 1572
    :try_start_1
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/IpSecService;->enforceTunnelFeatureAndPermissions(Ljava/lang/String;)V

    .line 1573
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p2

    .line 1574
    iget-object p2, p2, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelInterfaceRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    invoke-direct {p0, p2, p1}, Landroid/net/connectivity/com/android/server/IpSecService;->releaseResource(Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;I)V
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    .line 1575
    monitor-exit p0

    return-void

    :catchall_15
    move-exception p1

    :try_start_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw p1
.end method

.method protected declared-synchronized dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    monitor-enter p0

    .line 2121
    :try_start_1
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    const-string p3, "android.permission.DUMP"

    const-string v0, "IpSecService"

    invoke-virtual {p1, p3, v0}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 2123
    const-string p1, "IpSecService dump:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2124
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 2126
    const-string p1, "mUserResourceTracker:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2127
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1e

    .line 2128
    monitor-exit p0

    return-void

    :catchall_1e
    move-exception p1

    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method

.method public declared-synchronized getTransformState(I)Landroid/net/IpSecTransformState;
    .registers 7

    const-string v0, "getTransformState: failed to get IpSecTransformState"

    const-string v1, "getTransformState for spi "

    monitor-enter p0

    .line 1877
    :try_start_5
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.ACCESS_NETWORK_STATE"

    const-string v4, "IpsecService#getTransformState"

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, -0x1

    if-eq p1, v2, :cond_be

    .line 1884
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v2

    .line 1885
    iget-object v2, v2, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 1886
    invoke-virtual {v2, p1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;

    .line 1888
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getSpiRecord()Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/IpSecService$SpiRecord;->getSpi()I

    move-result v2

    .line 1891
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->getConfig()Landroid/net/IpSecConfig;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getDestinationAddress()Ljava/lang/String;

    move-result-object p1

    .line 1890
    invoke-static {p1}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    .line 1892
    const-string v3, "IpSecService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " destAddress "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catchall {:try_start_5 .. :try_end_50} :catchall_8f

    .line 1897
    :try_start_50
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mIpSecXfrmCtrl:Landroid/net/connectivity/com/android/server/IpSecXfrmController;

    invoke-static {v2}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->ipSecGetSa(Ljava/net/InetAddress;J)Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;

    move-result-object p1
    :try_end_5a
    .catch Landroid/system/ErrnoException; {:try_start_50 .. :try_end_5a} :catch_a0
    .catch Ljava/io/IOException; {:try_start_50 .. :try_end_5a} :catch_a0
    .catchall {:try_start_50 .. :try_end_5a} :catchall_8f

    if-eqz p1, :cond_91

    .line 1911
    :try_start_5c
    new-instance v0, Landroid/net/IpSecTransformState$Builder;

    invoke-direct {v0}, Landroid/net/IpSecTransformState$Builder;-><init>()V

    .line 1912
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->getTxSequenceNumber()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/IpSecTransformState$Builder;->setTxHighestSequenceNumber(J)Landroid/net/IpSecTransformState$Builder;

    move-result-object v0

    .line 1913
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->getRxSequenceNumber()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/IpSecTransformState$Builder;->setRxHighestSequenceNumber(J)Landroid/net/IpSecTransformState$Builder;

    move-result-object v0

    .line 1914
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->getPacketCount()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/IpSecTransformState$Builder;->setPacketCount(J)Landroid/net/IpSecTransformState$Builder;

    move-result-object v0

    .line 1915
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->getByteCount()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/IpSecTransformState$Builder;->setByteCount(J)Landroid/net/IpSecTransformState$Builder;

    move-result-object v0

    .line 1916
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->getBitmap()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/IpSecTransformState$Builder;->setReplayBitmap([B)Landroid/net/IpSecTransformState$Builder;

    move-result-object p1

    .line 1917
    invoke-virtual {p1}, Landroid/net/IpSecTransformState$Builder;->build()Landroid/net/IpSecTransformState;

    move-result-object p1
    :try_end_8d
    .catchall {:try_start_5c .. :try_end_8d} :catchall_8f

    .line 1911
    monitor-exit p0

    return-object p1

    :catchall_8f
    move-exception p1

    goto :goto_c6

    .line 1907
    :cond_91
    :try_start_91
    const-string p1, "IpSecService"

    const-string v0, "getTransformState: failed to get IpSecTransformState xfrmNewSaMsg is null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1908
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Failed to get IpSecTransformState"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_a0
    move-exception p1

    .line 1899
    const-string v1, "IpSecService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1900
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Failed to get IpSecTransformState"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 1881
    :cond_be
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This transform is already closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1900
    :goto_c6
    monitor-exit p0
    :try_end_c7
    .catchall {:try_start_91 .. :try_end_c7} :catchall_8f

    throw p1
.end method

.method public declared-synchronized migrateTransform(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    monitor-enter p0

    .line 1850
    :try_start_1
    const-string v0, "newSourceAddress was null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1851
    const-string v0, "newDestinationAddress was null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1853
    invoke-direct {p0, p4}, Landroid/net/connectivity/com/android/server/IpSecService;->enforceTunnelFeatureAndPermissions(Ljava/lang/String;)V

    .line 1854
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/IpSecService;->enforceMigrateFeature()V

    .line 1856
    iget-object p4, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p4, v0}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p4

    .line 1857
    iget-object p4, p4, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTransformRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 1858
    invoke-virtual {p4, p1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;

    .line 1859
    invoke-virtual {p1, p2, p3}, Landroid/net/connectivity/com/android/server/IpSecService$TransformRecord;->startMigration(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_28

    .line 1860
    monitor-exit p0

    return-void

    :catchall_28
    move-exception p1

    :try_start_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    throw p1
.end method

.method public declared-synchronized openUdpEncapsulationSocket(ILandroid/os/IBinder;)Landroid/net/IpSecUdpEncapResponse;
    .registers 15

    const-string v0, "Binding to port "

    monitor-enter p0

    .line 1287
    :try_start_3
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_dc

    if-eqz v1, :cond_24

    const/high16 v1, 0x10000

    if-lt p1, v1, :cond_24

    .line 1288
    :try_start_d
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.NETWORK_SETTINGS"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermissionOr(Landroid/content/Context;[Ljava/lang/String;)V

    sub-int/2addr p1, v1

    .line 1290
    sget v1, Landroid/system/OsConstants;->AF_INET6:I

    .line 1291
    sget-object v2, Landroid/net/connectivity/com/android/server/IpSecService;->IN6ADDR_ANY:Ljava/net/InetAddress;
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_1f

    :goto_1d
    move v6, v1

    goto :goto_29

    :catchall_1f
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto/16 :goto_ff

    .line 1293
    :cond_24
    :try_start_24
    sget v1, Landroid/system/OsConstants;->AF_INET:I

    .line 1294
    sget-object v2, Landroid/net/connectivity/com/android/server/IpSecService;->INADDR_ANY:Ljava/net/InetAddress;
    :try_end_28
    .catchall {:try_start_24 .. :try_end_28} :catchall_dc

    goto :goto_1d

    :goto_29
    if-eqz p1, :cond_3d

    const/16 v1, 0x400

    if-lt p1, v1, :cond_35

    const v1, 0xffff

    if-gt p1, v1, :cond_35

    goto :goto_3d

    .line 1298
    :cond_35
    :try_start_35
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Specified port number must be a valid non-reserved UDP port"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3d
    .catchall {:try_start_35 .. :try_end_3d} :catchall_1f

    .line 1301
    :cond_3d
    :goto_3d
    :try_start_3d
    const-string v1, "Null Binder passed to openUdpEncapsulationSocket"

    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1303
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1304
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-virtual {v3, v1}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v3

    move-object v4, v3

    .line 1305
    iget v3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextResourceId:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextResourceId:I
    :try_end_53
    .catchall {:try_start_3d .. :try_end_53} :catchall_dc

    const/4 v5, 0x0

    const/4 v7, 0x1

    .line 1309
    :try_start_55
    iget-object v8, v4, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSocketQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    invoke-virtual {v8}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->isAvailable()Z

    move-result v8
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_5b} :catch_64
    .catch Landroid/system/ErrnoException; {:try_start_55 .. :try_end_5b} :catch_64
    .catchall {:try_start_55 .. :try_end_5b} :catchall_dc

    if-nez v8, :cond_67

    .line 1310
    :try_start_5d
    new-instance p1, Landroid/net/IpSecUdpEncapResponse;

    invoke-direct {p1, v7}, Landroid/net/IpSecUdpEncapResponse;-><init>(I)V
    :try_end_62
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_62} :catch_64
    .catch Landroid/system/ErrnoException; {:try_start_5d .. :try_end_62} :catch_64
    .catchall {:try_start_5d .. :try_end_62} :catchall_1f

    monitor-exit p0

    return-object p1

    :catch_64
    move-object v2, p0

    goto/16 :goto_eb

    .line 1315
    :cond_67
    :try_start_67
    sget v8, Landroid/system/OsConstants;->SOCK_DGRAM:I

    sget v9, Landroid/system/OsConstants;->IPPROTO_UDP:I

    invoke-static {v6, v8, v9}, Landroid/system/Os;->socket(III)Ljava/io/FileDescriptor;

    move-result-object v8
    :try_end_6f
    .catchall {:try_start_67 .. :try_end_6f} :catchall_e3

    .line 1316
    :try_start_6f
    invoke-static {v8}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object v10
    :try_end_73
    .catchall {:try_start_6f .. :try_end_73} :catchall_df

    .line 1318
    :try_start_73
    invoke-static {v8}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 1321
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUidFdTagger:Landroid/net/connectivity/com/android/server/IpSecService$UidFdTagger;

    invoke-virtual {v10}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v8

    invoke-interface {v5, v8, v1}, Landroid/net/connectivity/com/android/server/IpSecService$UidFdTagger;->tag(Ljava/io/FileDescriptor;I)V

    .line 1324
    invoke-virtual {v10}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    sget v8, Landroid/system/OsConstants;->UDP_ENCAP:I

    sget v11, Landroid/system/OsConstants;->UDP_ENCAP_ESPINUDP:I

    .line 1323
    invoke-static {v5, v9, v8, v11}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 1329
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v5, v10, v1}, Landroid/net/connectivity/android/net/INetd;->ipSecSetEncapSocketOwner(Landroid/os/ParcelFileDescriptor;I)V
    :try_end_8f
    .catch Ljava/io/IOException; {:try_start_73 .. :try_end_8f} :catch_ab
    .catch Landroid/system/ErrnoException; {:try_start_73 .. :try_end_8f} :catch_ab
    .catchall {:try_start_73 .. :try_end_8f} :catchall_dc

    if-eqz p1, :cond_ae

    .line 1331
    :try_start_91
    const-string v1, "IpSecService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1332
    invoke-virtual {v10}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-static {v0, v2, p1}, Landroid/system/Os;->bind(Ljava/io/FileDescriptor;Ljava/net/InetAddress;I)V
    :try_end_a9
    .catch Ljava/io/IOException; {:try_start_91 .. :try_end_a9} :catch_ab
    .catch Landroid/system/ErrnoException; {:try_start_91 .. :try_end_a9} :catch_ab
    .catchall {:try_start_91 .. :try_end_a9} :catchall_1f

    :goto_a9
    move v5, p1

    goto :goto_b7

    :catch_ab
    move-object v2, p0

    :catch_ac
    move-object v5, v10

    goto :goto_eb

    .line 1334
    :cond_ae
    :try_start_ae
    invoke-virtual {v10}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-direct {p0, p1, v6, v2}, Landroid/net/connectivity/com/android/server/IpSecService;->bindToRandomPort(Ljava/io/FileDescriptor;ILjava/net/InetAddress;)I

    move-result p1

    goto :goto_a9

    .line 1337
    :goto_b7
    iget-object p1, v4, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mEncapSocketRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    new-instance v1, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;

    .line 1340
    invoke-virtual {v10}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4
    :try_end_c1
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_c1} :catch_ab
    .catch Landroid/system/ErrnoException; {:try_start_ae .. :try_end_c1} :catch_ab
    .catchall {:try_start_ae .. :try_end_c1} :catchall_dc

    move-object v2, p0

    :try_start_c2
    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;ILjava/io/FileDescriptor;II)V

    const/4 p0, 0x0

    new-array v4, p0, [Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;

    invoke-direct {v0, v2, v1, p2, v4}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;Landroid/net/connectivity/com/android/server/IpSecService$IResource;Landroid/os/IBinder;[Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;)V

    .line 1337
    invoke-virtual {p1, v3, v0}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->put(ILandroid/net/connectivity/com/android/server/IpSecService$RefcountedResource;)V

    .line 1343
    new-instance p1, Landroid/net/IpSecUdpEncapResponse;

    .line 1344
    invoke-virtual {v10}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p2

    invoke-direct {p1, p0, v3, v5, p2}, Landroid/net/IpSecUdpEncapResponse;-><init>(IIILjava/io/FileDescriptor;)V
    :try_end_d7
    .catch Ljava/io/IOException; {:try_start_c2 .. :try_end_d7} :catch_ac
    .catch Landroid/system/ErrnoException; {:try_start_c2 .. :try_end_d7} :catch_ac
    .catchall {:try_start_c2 .. :try_end_d7} :catchall_d9

    .line 1343
    monitor-exit v2

    return-object p1

    :catchall_d9
    move-exception v0

    :goto_da
    move-object p1, v0

    goto :goto_ff

    :catchall_dc
    move-exception v0

    move-object v2, p0

    goto :goto_da

    :catchall_df
    move-exception v0

    move-object v2, p0

    move-object p0, v0

    goto :goto_e7

    :catchall_e3
    move-exception v0

    move-object v2, p0

    move-object p0, v0

    move-object v8, v5

    .line 1318
    :goto_e7
    :try_start_e7
    invoke-static {v8}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 1319
    throw p0
    :try_end_eb
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_eb} :catch_eb
    .catch Landroid/system/ErrnoException; {:try_start_e7 .. :try_end_eb} :catch_eb
    .catchall {:try_start_e7 .. :try_end_eb} :catchall_d9

    :catch_eb
    :goto_eb
    if-eqz v5, :cond_f8

    .line 1348
    :try_start_ed
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_f0
    .catch Ljava/io/IOException; {:try_start_ed .. :try_end_f0} :catch_f1
    .catchall {:try_start_ed .. :try_end_f0} :catchall_d9

    goto :goto_f8

    .line 1352
    :catch_f1
    :try_start_f1
    const-string p0, "IpSecService"

    const-string p1, "Failed to close pFd."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1357
    :cond_f8
    :goto_f8
    new-instance p0, Landroid/net/IpSecUdpEncapResponse;

    invoke-direct {p0, v7}, Landroid/net/IpSecUdpEncapResponse;-><init>(I)V
    :try_end_fd
    .catchall {:try_start_f1 .. :try_end_fd} :catchall_d9

    monitor-exit v2

    return-object p0

    :goto_ff
    :try_start_ff
    monitor-exit v2
    :try_end_100
    .catchall {:try_start_ff .. :try_end_100} :catchall_d9

    throw p1
.end method

.method releaseNetId(I)V
    .registers 3

    .line 857
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mTunnelNetIds:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    .line 858
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mTunnelNetIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 859
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public declared-synchronized releaseSecurityParameterIndex(I)V
    .registers 4

    monitor-enter p0

    .line 1215
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v0

    .line 1216
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSpiRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/IpSecService;->releaseResource(Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;I)V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 1217
    monitor-exit p0

    return-void

    :catchall_12
    move-exception p1

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p1
.end method

.method public declared-synchronized removeAddressFromTunnelInterface(ILandroid/net/LinkAddress;Ljava/lang/String;)V
    .registers 5

    monitor-enter p0

    .line 1512
    :try_start_1
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/IpSecService;->enforceTunnelFeatureAndPermissions(Ljava/lang/String;)V

    .line 1514
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p3

    .line 1517
    iget-object p3, p3, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelInterfaceRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 1518
    invoke-virtual {p3, p1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_2d

    .line 1523
    :try_start_16
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->-$$Nest$fgetmInterfaceName(Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;)Ljava/lang/String;

    move-result-object p1

    .line 1525
    invoke-virtual {p2}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    .line 1526
    invoke-virtual {p2}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result p2

    .line 1523
    invoke-interface {p3, p1, v0, p2}, Landroid/net/connectivity/android/net/INetd;->interfaceDelAddress(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_2b} :catch_2f
    .catchall {:try_start_16 .. :try_end_2b} :catchall_2d

    .line 1530
    monitor-exit p0

    return-void

    :catchall_2d
    move-exception p1

    goto :goto_35

    :catch_2f
    move-exception p1

    .line 1528
    :try_start_30
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1

    :goto_35
    monitor-exit p0
    :try_end_36
    .catchall {:try_start_30 .. :try_end_36} :catchall_2d

    throw p1
.end method

.method public declared-synchronized removeTransportModeTransforms(Landroid/os/ParcelFileDescriptor;)V
    .registers 6

    const-string v0, "removeTransportModeTransforms close pfd:"

    const-string v1, "removeTransportModeTransforms close pfd:"

    monitor-enter p0

    .line 1978
    :try_start_5
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v2, p1}, Landroid/net/connectivity/android/net/INetd;->ipSecRemoveTransportModeTransform(Landroid/os/ParcelFileDescriptor;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_24

    .line 1988
    :try_start_a
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_d} :catch_10
    .catchall {:try_start_a .. :try_end_d} :catchall_e

    goto :goto_22

    :catchall_e
    move-exception p1

    goto :goto_3c

    :catch_10
    move-exception p1

    .line 1990
    :try_start_11
    const-string v0, "IpSecService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22
    .catchall {:try_start_11 .. :try_end_22} :catchall_e

    .line 1993
    :goto_22
    monitor-exit p0

    return-void

    :catchall_24
    move-exception v1

    .line 1988
    :try_start_25
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_28} :catch_29
    .catchall {:try_start_25 .. :try_end_28} :catchall_e

    goto :goto_3b

    :catch_29
    move-exception p1

    .line 1990
    :try_start_2a
    const-string v2, "IpSecService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1992
    :goto_3b
    throw v1

    :goto_3c
    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_2a .. :try_end_3d} :catchall_e

    throw p1
.end method

.method reserveNetId()I
    .registers 8

    .line 839
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetIdRange:Landroid/util/Range;

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetIdRange:Landroid/util/Range;

    invoke-virtual {v1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 840
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mTunnelNetIds:Landroid/util/SparseBooleanArray;

    monitor-enter v2

    const/4 v3, 0x0

    :goto_1f
    if-ge v3, v0, :cond_58

    .line 842
    :try_start_21
    iget v4, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextTunnelNetId:I

    add-int/lit8 v5, v4, 0x1

    .line 843
    iput v5, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextTunnelNetId:I

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetIdRange:Landroid/util/Range;

    invoke-virtual {v6}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-le v5, v6, :cond_46

    .line 844
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNetIdRange:Landroid/util/Range;

    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mNextTunnelNetId:I

    goto :goto_46

    :catchall_44
    move-exception p0

    goto :goto_60

    .line 846
    :cond_46
    :goto_46
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mTunnelNetIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v5

    if-nez v5, :cond_55

    .line 847
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mTunnelNetIds:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, v4, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 848
    monitor-exit v2

    return v4

    :cond_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    .line 851
    :cond_58
    monitor-exit v2
    :try_end_59
    .catchall {:try_start_21 .. :try_end_59} :catchall_44

    .line 852
    const-string p0, "No free netIds to allocate"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 851
    :goto_60
    :try_start_60
    monitor-exit v2
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_44

    throw p0
.end method

.method public declared-synchronized setNetworkForTunnelInterface(ILandroid/net/Network;Ljava/lang/String;)V
    .registers 5

    monitor-enter p0

    .line 1536
    :try_start_1
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/IpSecService;->enforceTunnelFeatureAndPermissions(Ljava/lang/String;)V

    .line 1537
    const-string p3, "No underlying network was specified"

    invoke-static {p2, p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1539
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mUserResourceTracker:Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/net/connectivity/com/android/server/IpSecService$UserResourceTracker;->getUserRecord(I)Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p3

    .line 1543
    iget-object p3, p3, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mTunnelInterfaceRecords:Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;

    .line 1544
    invoke-virtual {p3, p1}, Landroid/net/connectivity/com/android/server/IpSecService$RefcountedResourceArray;->getResourceOrThrow(I)Landroid/net/connectivity/com/android/server/IpSecService$IResource;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;

    .line 1546
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService;->mContext:Landroid/content/Context;

    const-class v0, Landroid/net/ConnectivityManager;

    .line 1547
    invoke-virtual {p3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/ConnectivityManager;

    .line 1548
    invoke-virtual {p3, p2}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object p3

    if-eqz p3, :cond_48

    .line 1554
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_40

    .line 1562
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/IpSecService$TunnelInterfaceRecord;->setUnderlyingNetwork(Landroid/net/Network;)V
    :try_end_3c
    .catchall {:try_start_1 .. :try_end_3c} :catchall_3e

    .line 1563
    monitor-exit p0

    return-void

    :catchall_3e
    move-exception p1

    goto :goto_50

    .line 1555
    :cond_40
    :try_start_40
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Underlying network cannot be the network being exposed by this tunnel"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1550
    :cond_48
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "LinkProperties is null. The underlyingNetwork may not be functional"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1563
    :goto_50
    monitor-exit p0
    :try_end_51
    .catchall {:try_start_40 .. :try_end_51} :catchall_3e

    throw p1
.end method

.method validateAlgorithms(Landroid/net/IpSecConfig;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 1579
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getAuthentication()Landroid/net/IpSecAlgorithm;

    move-result-object p0

    .line 1580
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getEncryption()Landroid/net/IpSecAlgorithm;

    move-result-object v0

    .line 1581
    invoke-virtual {p1}, Landroid/net/IpSecConfig;->getAuthenticatedEncryption()Landroid/net/IpSecAlgorithm;

    move-result-object p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_17

    if-nez v0, :cond_17

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    move v3, v2

    goto :goto_18

    :cond_17
    :goto_17
    move v3, v1

    .line 1584
    :goto_18
    const-string v4, "No Encryption or Authentication algorithms specified"

    invoke-static {v3, v4}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-eqz p0, :cond_28

    .line 1588
    invoke-virtual {p0}, Landroid/net/IpSecAlgorithm;->isAuthentication()Z

    move-result v3

    if-eqz v3, :cond_26

    goto :goto_28

    :cond_26
    move v3, v2

    goto :goto_29

    :cond_28
    :goto_28
    move v3, v1

    :goto_29
    const-string v4, "Unsupported algorithm for Authentication"

    .line 1587
    invoke-static {v3, v4}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-eqz v0, :cond_39

    .line 1591
    invoke-virtual {v0}, Landroid/net/IpSecAlgorithm;->isEncryption()Z

    move-result v3

    if-eqz v3, :cond_37

    goto :goto_39

    :cond_37
    move v3, v2

    goto :goto_3a

    :cond_39
    :goto_39
    move v3, v1

    :goto_3a
    const-string v4, "Unsupported algorithm for Encryption"

    .line 1590
    invoke-static {v3, v4}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-eqz p1, :cond_4a

    .line 1593
    invoke-virtual {p1}, Landroid/net/IpSecAlgorithm;->isAead()Z

    move-result v3

    if-eqz v3, :cond_48

    goto :goto_4a

    :cond_48
    move v3, v2

    goto :goto_4b

    :cond_4a
    :goto_4a
    move v3, v1

    :goto_4b
    const-string v4, "Unsupported algorithm for Authenticated Encryption"

    .line 1592
    invoke-static {v3, v4}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-eqz p1, :cond_58

    if-nez p0, :cond_57

    if-nez v0, :cond_57

    goto :goto_58

    :cond_57
    move v1, v2

    .line 1595
    :cond_58
    :goto_58
    const-string p0, "Authenticated Encryption is mutually exclusive with other Authentication or Encryption algorithms"

    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    return-void
.end method
