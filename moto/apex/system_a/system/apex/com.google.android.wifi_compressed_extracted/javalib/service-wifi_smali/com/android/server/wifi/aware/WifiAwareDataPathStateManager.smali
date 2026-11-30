.class public Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;
.super Ljava/lang/Object;
.source "WifiAwareDataPathStateManager.java"


# static fields
.field public static final ADDRESS_VALIDATION_RETRY_INTERVAL_MS:I = 0x3e8

.field public static final ADDRESS_VALIDATION_TIMEOUT_MS:I = 0x1388

.field private static final sNetworkCapabilitiesFilter:Landroid/net/NetworkCapabilities;

.field private static sVdbg:Z = false


# instance fields
.field mAllowNdpResponderFromAnyOverride:Z

.field private mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private mContext:Landroid/content/Context;

.field private final mDelayNetworkValidationMap:Landroid/util/SparseArray;

.field private mHandler:Landroid/os/Handler;

.field private final mInterfaces:Ljava/util/Set;

.field private mLooper:Landroid/os/Looper;

.field private final mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

.field public mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

.field private mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

.field private final mNetworkRequestsCache:Landroid/util/ArrayMap;

.field public mNiWrapper:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;

.field private mPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

.field private final mUsedNdis:Ljava/util/Set;

.field private mVerboseLoggingEnabled:Z

.field private mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

.field private mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public static synthetic $r8$lambda$CHA5C9EV3UtjH5ccUC6Z-LlqQY8(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;Z[B)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->lambda$handleAddressValidation$0(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;Z[B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAwareMetrics(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/aware/WifiAwareMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaces(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMgr(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/aware/WifiAwareStateManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkRequestsCache(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPermissionsWrapper(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/util/WifiPermissionsWrapper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)Lcom/android/server/wifi/util/WifiPermissionsUtil;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcleanNetworkValidationTask(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->cleanNetworkValidationTask(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetNetworkRequestByCanonicalDescriptor(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;)Ljava/util/Map$Entry;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getNetworkRequestByCanonicalDescriptor(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mselectChannelForRequest(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->selectChannelForRequest(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mselectInterfaceForRequest(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->selectInterfaceForRequest(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetsNetworkCapabilitiesFilter()Landroid/net/NetworkCapabilities;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sNetworkCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsVdbg()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    return v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 125
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->makeNetworkCapabilitiesFilter()Landroid/net/NetworkCapabilities;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sNetworkCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/Clock;)V
    .registers 5

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 120
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    .line 123
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;-><init>(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;)V

    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNiWrapper:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;

    .line 126
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    .line 127
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mUsedNdis:Ljava/util/Set;

    .line 128
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    .line 139
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mDelayNetworkValidationMap:Landroid/util/SparseArray;

    .line 142
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAllowNdpResponderFromAnyOverride:Z

    .line 145
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    .line 146
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mClock:Lcom/android/server/wifi/Clock;

    return-void
.end method

.method private cleanNetworkValidationTask(I)V
    .registers 4

    .line 1994
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mDelayNetworkValidationMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 1996
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1997
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mDelayNetworkValidationMap:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    :cond_12
    return-void
.end method

.method private createAddNeighborRtNetlinkNeighborMessage(ILjava/net/Inet6Address;[B)[B
    .registers 5

    .line 733
    new-instance p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;

    invoke-direct {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;-><init>()V

    const/16 v0, 0x1c

    .line 734
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->setNlMsgType(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;

    move-result-object p0

    const/16 v0, 0x505

    .line 735
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->setNlMsgFlags(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;

    move-result-object p0

    const/4 v0, 0x1

    .line 736
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->setNlMsgSeq(I)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;

    move-result-object p0

    .line 737
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->setIfIndex(I)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;

    move-result-object p0

    const/16 p1, 0x80

    .line 738
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->setState(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;

    move-result-object p0

    .line 739
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->setDestination(Ljava/net/InetAddress;)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;

    move-result-object p0

    .line 740
    invoke-virtual {p0, p3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->setLinkLayerAddress([B)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;

    move-result-object p0

    .line 741
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->build()Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;

    move-result-object p0

    .line 743
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object p1

    iget p1, p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    new-array p1, p1, [B

    .line 744
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 745
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 746
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->pack(Ljava/nio/ByteBuffer;)V

    return-object p1
.end method

.method private declareUnfullfillable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V
    .registers 2

    .line 833
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    const/16 p0, 0x68

    .line 834
    iput p0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    return-void
.end method

.method private getInet6Address(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;[BLjava/net/NetworkInterface;)V
    .registers 9

    const/4 v0, 0x0

    .line 706
    :try_start_1
    iget-object v1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6Override:[B

    if-nez v1, :cond_14

    .line 707
    invoke-static {p2}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/MacAddress;->getLinkLocalIpv6FromEui48Mac()Ljava/net/Inet6Address;

    move-result-object p2

    invoke-virtual {p2}, Ljava/net/Inet6Address;->getAddress()[B

    move-result-object p2

    goto :goto_57

    :catch_12
    move-exception p2

    goto :goto_5e

    :cond_14
    const/16 p2, 0x10

    .line 709
    new-array p2, p2, [B

    const/4 v2, -0x2

    const/4 v3, 0x0

    .line 710
    aput-byte v2, p2, v3

    const/16 v2, -0x80

    const/4 v4, 0x1

    .line 711
    aput-byte v2, p2, v4

    .line 712
    aget-byte v2, v1, v3

    const/16 v3, 0x8

    aput-byte v2, p2, v3

    .line 713
    aget-byte v2, v1, v4

    const/16 v3, 0x9

    aput-byte v2, p2, v3

    const/4 v2, 0x2

    .line 714
    aget-byte v2, v1, v2

    const/16 v3, 0xa

    aput-byte v2, p2, v3

    const/4 v2, 0x3

    .line 715
    aget-byte v2, v1, v2

    const/16 v3, 0xb

    aput-byte v2, p2, v3

    const/4 v2, 0x4

    .line 716
    aget-byte v2, v1, v2

    const/16 v3, 0xc

    aput-byte v2, p2, v3

    const/4 v2, 0x5

    .line 717
    aget-byte v2, v1, v2

    const/16 v3, 0xd

    aput-byte v2, p2, v3

    const/4 v2, 0x6

    .line 718
    aget-byte v2, v1, v2

    const/16 v3, 0xe

    aput-byte v2, p2, v3

    const/4 v2, 0x7

    .line 719
    aget-byte v1, v1, v2

    const/16 v2, 0xf

    aput-byte v1, p2, v2

    .line 721
    :goto_57
    invoke-static {v0, p2, p3}, Ljava/net/Inet6Address;->getByAddress(Ljava/lang/String;[BLjava/net/NetworkInterface;)Ljava/net/Inet6Address;

    move-result-object p2

    iput-object p2, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6:Ljava/net/Inet6Address;
    :try_end_5d
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_5d} :catch_12

    return-void

    .line 723
    :goto_5e
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_75

    .line 724
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "onDataPathConfirm: error obtaining scoped IPv6 address -- "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "WifiAwareDataPathStMgr"

    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 726
    :cond_75
    iput-object v0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6:Ljava/net/Inet6Address;

    return-void
.end method

.method private getNetworkRequestByCanonicalDescriptor(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;)Ljava/util/Map$Entry;
    .registers 6

    .line 228
    sget-boolean v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    const-string v1, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "getNetworkRequestByCanonicalDescriptor: cci="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_21
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 231
    sget-boolean v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz v2, :cond_58

    .line 232
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getNetworkRequestByCanonicalDescriptor: entry="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " --> cci="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->getCanonicalDescriptor()Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 232
    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    :cond_58
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->getCanonicalDescriptor()Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;->matches(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;)Z

    move-result v2

    if-eqz v2, :cond_21

    return-object v0

    :cond_69
    const/4 p0, 0x0

    return-object p0
.end method

.method private getNetworkRequestByNdpId(I)Ljava/util/Map$Entry;
    .registers 4

    .line 217
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 218
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_a

    return-object v0

    :cond_25
    const/4 p0, 0x0

    return-object p0
.end method

.method private handleAddressValidation(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;Z[B)V
    .registers 17

    move-object/from16 v5, p4

    .line 752
    const-string v3, "WifiAwareDataPathStMgr"

    new-instance v4, Landroid/net/NetworkCapabilities$Builder;

    sget-object v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sNetworkCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    invoke-direct {v4, v0}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 754
    new-instance v6, Landroid/net/LinkProperties;

    invoke-direct {v6}, Landroid/net/LinkProperties;-><init>()V

    const/4 v7, 0x0

    .line 757
    :try_start_11
    iget-object v0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-static {v0}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v7

    .line 758
    invoke-direct {p0, p2, v5, v7}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getInet6Address(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;[BLjava/net/NetworkInterface;)V
    :try_end_1a
    .catch Ljava/net/SocketException; {:try_start_11 .. :try_end_1a} :catch_1b

    goto :goto_35

    :catch_1b
    move-exception v0

    .line 760
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "onDataPathConfirm: ACCEPT nnri="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ": can\'t get network interface - "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 763
    :goto_35
    iget-object v0, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6:Ljava/net/Inet6Address;

    if-eqz v0, :cond_122

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNiWrapper:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;

    invoke-virtual {v0, p1, v4, v6, v7}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;->configureAgentProperties(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Landroid/net/NetworkCapabilities$Builder;Landroid/net/LinkProperties;Ljava/net/NetworkInterface;)Z

    move-result v0

    if-eqz v0, :cond_122

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNiWrapper:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;

    .line 765
    invoke-virtual {v0, v6}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;->isAddressUsable(Landroid/net/LinkProperties;)Z

    move-result v0

    if-nez v0, :cond_4b

    goto/16 :goto_122

    .line 781
    :cond_4b
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mDelayNetworkValidationMap:Landroid/util/SparseArray;

    iget v8, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->ndpId:I

    invoke-virtual {v0, v8}, Landroid/util/SparseArray;->remove(I)V

    const/4 v11, 0x0

    if-nez v7, :cond_57

    move v0, v11

    goto :goto_5b

    .line 782
    :cond_57
    invoke-virtual {v7}, Ljava/net/NetworkInterface;->getIndex()I

    move-result v0

    .line 783
    :goto_5b
    iget-object v7, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6:Ljava/net/Inet6Address;

    invoke-direct {p0, v0, v7, v5}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->createAddNeighborRtNetlinkNeighborMessage(ILjava/net/Inet6Address;[B)[B

    move-result-object v0

    .line 785
    :try_start_61
    sget v5, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    const-wide/16 v7, 0x12c

    invoke-static {v5, v0, v7, v8}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->sendOneShotKernelMessage(I[BJ)V
    :try_end_68
    .catch Landroid/system/ErrnoException; {:try_start_61 .. :try_end_68} :catch_69

    goto :goto_7b

    :catch_69
    move-exception v0

    .line 787
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "Add IPv6 neighbor failed: "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 791
    :goto_7b
    iget-object v0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkAgent:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;

    if-nez v0, :cond_e8

    .line 793
    new-instance v0, Landroid/net/wifi/aware/WifiAwareNetworkInfo;

    iget-object v5, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6:Ljava/net/Inet6Address;

    iget v7, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerPort:I

    iget v8, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerTransportProtocol:I

    iget-object v9, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->channelInfos:Ljava/util/List;

    invoke-direct {v0, v5, v7, v8, v9}, Landroid/net/wifi/aware/WifiAwareNetworkInfo;-><init>(Ljava/net/Inet6Address;IILjava/util/List;)V

    .line 796
    invoke-virtual {v4, v0}, Landroid/net/NetworkCapabilities$Builder;->setTransportInfo(Landroid/net/TransportInfo;)Landroid/net/NetworkCapabilities$Builder;

    .line 797
    iget-boolean v5, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    if-eqz v5, :cond_a4

    .line 798
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "onDataPathConfirm: AwareNetworkInfo="

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    :cond_a4
    new-instance v0, Landroid/net/NetworkAgentConfig$Builder;

    invoke-direct {v0}, Landroid/net/NetworkAgentConfig$Builder;-><init>()V

    const/4 v3, -0x1

    .line 801
    invoke-virtual {v0, v3}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyType(I)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object v0

    const-string v3, "WIFI_AWARE_FACTORY"

    .line 802
    invoke-virtual {v0, v3}, Landroid/net/NetworkAgentConfig$Builder;->setLegacyTypeName(Ljava/lang/String;)Landroid/net/NetworkAgentConfig$Builder;

    move-result-object v0

    .line 803
    invoke-virtual {v0}, Landroid/net/NetworkAgentConfig$Builder;->build()Landroid/net/NetworkAgentConfig;

    move-result-object v8

    .line 804
    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mLooper:Landroid/os/Looper;

    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mContext:Landroid/content/Context;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "WIFI_AWARE_AGENT_"

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->ndpId:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 805
    invoke-virtual {v4}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v4

    iget-object v7, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    .line 806
    invoke-virtual {v7}, Lcom/android/wifi/x/android/net/NetworkFactory;->getProvider()Landroid/net/NetworkProvider;

    move-result-object v9

    const/4 v7, 0x1

    move-object v1, v5

    move-object v5, v4

    move-object v4, v1

    move-object v1, p0

    move-object v10, p1

    invoke-direct/range {v0 .. v10}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;-><init>(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;ILandroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    iput-object v0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkAgent:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;

    .line 807
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNiWrapper:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInterfaceWrapper;->setConnected(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;)V

    .line 809
    :cond_e8
    iget-object v0, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->channelInfos:Ljava/util/List;

    if-eqz v0, :cond_fe

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_fe

    .line 810
    iget-object v0, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->channelInfos:Ljava/util/List;

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/WifiAwareChannelInfo;

    invoke-virtual {v0}, Landroid/net/wifi/aware/WifiAwareChannelInfo;->getChannelFrequencyMhz()I

    move-result v11

    :cond_fe
    move v10, v11

    .line 811
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iget-object v0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v6, v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    iget-wide v7, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->startTimestamp:J

    iget-object v0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v9, v0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    const/4 v4, 0x0

    move v5, p3

    invoke-virtual/range {v3 .. v10}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordNdpStatus(IZIJII)V

    .line 814
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iget v3, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->uid:I

    iget-object v2, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->packageName:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v0, v3, v2, v4}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordNdpCreation(ILjava/lang/String;Ljava/util/Map;)V

    .line 815
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiLockManager;->updateAwareConnected(Z)V

    return-void

    .line 766
    :cond_122
    :goto_122
    sget-boolean v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz v0, :cond_12b

    .line 767
    const-string v0, "Failed address validation"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    :cond_12b
    iget v0, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->ndpId:I

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->isAddressValidationExpired(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;I)Z

    move-result v0

    if-nez v0, :cond_15a

    .line 770
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mDelayNetworkValidationMap:Landroid/util/SparseArray;

    iget v3, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->ndpId:I

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_149

    .line 772
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 773
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mDelayNetworkValidationMap:Landroid/util/SparseArray;

    iget v4, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->ndpId:I

    invoke-virtual {v3, v4, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_149
    move-object v6, v0

    .line 775
    iget-object v7, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;Z[B)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {v7, v0, v6, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    :cond_15a
    return-void
.end method

.method private isAddressValidationExpired(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;I)Z
    .registers 7

    .line 819
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->startValidationTimestamp:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-lez v0, :cond_29

    .line 821
    const-string v0, "WifiAwareDataPathStMgr"

    const-string v1, "Timed-out while waiting for IPv6 address to be usable"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 822
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    .line 823
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mDelayNetworkValidationMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->remove(I)V

    .line 824
    iget-object p2, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    if-eqz p2, :cond_27

    .line 825
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->declareUnfullfillable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    :cond_27
    const/4 p0, 0x1

    return p0

    :cond_29
    const/4 p0, 0x0

    return p0
.end method

.method private isInterfaceUpAndUsedByAnotherNdp(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)Z
    .registers 5

    .line 1265
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    if-ne v0, p1, :cond_19

    goto :goto_a

    .line 1270
    :cond_19
    iget-object v1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    iget v0, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v1, 0x65

    if-eq v0, v1, :cond_2d

    const/16 v1, 0x68

    if-ne v0, v1, :cond_a

    :cond_2d
    const/4 p0, 0x1

    return p0

    :cond_2f
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$handleAddressValidation$0(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;Z[B)V
    .registers 5

    .line 776
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->handleAddressValidation(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;Z[B)V

    return-void
.end method

.method private static makeNetworkCapabilitiesFilter()Landroid/net/NetworkCapabilities;
    .registers 2

    .line 150
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/4 v1, 0x5

    .line 151
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xc

    .line 152
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->removeCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xf

    .line 153
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xb

    .line 154
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x12

    .line 155
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x14

    .line 156
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xd

    .line 157
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xe

    .line 158
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    new-instance v1, Landroid/net/MatchAllNetworkSpecifier;

    invoke-direct {v1}, Landroid/net/MatchAllNetworkSpecifier;-><init>()V

    .line 159
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 160
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 161
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 162
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setSignalStrength(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 163
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_55

    const/16 v1, 0x1c

    .line 164
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    .line 166
    :cond_55
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    return-object v0
.end method

.method private selectChannelForRequest(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)I
    .registers 2

    .line 0
    const/16 p0, 0x985

    return p0
.end method

.method private selectInterfaceForRequest(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)Ljava/lang/String;
    .registers 11

    .line 1295
    new-instance v0, Ljava/util/TreeSet;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    .line 1296
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1297
    new-instance v2, Ljava/util/TreeSet;

    invoke-direct {v2}, Ljava/util/TreeSet;-><init>()V

    .line 1299
    iget-boolean v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const-string v4, "selectInterfaceForRequest: req="

    const-string v5, "WifiAwareDataPathStMgr"

    if-eqz v3, :cond_32

    .line 1300
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", mNetworkRequestsCache="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1303
    :cond_32
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mUsedNdis:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_38
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_48

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1304
    invoke-interface {v0, v6}, Ljava/util/SortedSet;->remove(Ljava/lang/Object;)Z

    goto :goto_38

    .line 1307
    :cond_48
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_52
    :goto_52
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    if-eq v6, p1, :cond_52

    .line 1308
    iget-object v7, v6, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    if-nez v7, :cond_65

    goto :goto_52

    .line 1312
    :cond_65
    iget-object v7, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    iget-object v8, v6, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    invoke-static {v7, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7

    if-eqz v7, :cond_90

    .line 1313
    iget-object v7, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f020017

    .line 1314
    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v7

    if-eqz v7, :cond_8a

    .line 1315
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_87

    .line 1316
    const-string p0, "Using the same NDI to the same peer with security upgrade feature enabled."

    invoke-static {v5, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1319
    :cond_87
    iget-object p0, v6, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    return-object p0

    .line 1321
    :cond_8a
    iget-object v7, v6, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_95

    .line 1323
    :cond_90
    iget-object v7, v6, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-interface {v2, v7}, Ljava/util/SortedSet;->add(Ljava/lang/Object;)Z

    .line 1325
    :goto_95
    iget-object v6, v6, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/SortedSet;->remove(Ljava/lang/Object;)Z

    goto :goto_52

    .line 1328
    :cond_9b
    sget-boolean v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz v3, :cond_ca

    .line 1329
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "selectInterfaceForRequest: unUsed="

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", inuse="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", invalid"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", allInterfaces"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1334
    :cond_ca
    invoke-interface {v0}, Ljava/util/SortedSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_d7

    .line 1335
    invoke-interface {v0}, Ljava/util/SortedSet;->first()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 1339
    :cond_d7
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020013

    .line 1340
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    const/4 v0, 0x0

    const-string v3, " - no interfaces available!"

    if-nez p0, :cond_fc

    .line 1341
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1345
    :cond_fc
    invoke-interface {v2}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_100
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_113

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1346
    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_100

    return-object v2

    .line 1351
    :cond_113
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private tearDownInterfaceIfPossible(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V
    .registers 6

    .line 1236
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "tearDownInterfaceIfPossible: nnri="

    const-string v2, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_17

    .line 1237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1240
    :cond_17
    iget-object v0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_62

    .line 1241
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->isInterfaceUpAndUsedByAnotherNdp(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 1243
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_62

    .line 1244
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tearDownInterfaceIfPossible: interfaceName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", still in use - not turning down"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_62

    .line 1249
    :cond_42
    :try_start_42
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    iget-object v3, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/util/NetdWrapper;->setInterfaceDown(Ljava/lang/String;)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_49} :catch_4a

    goto :goto_62

    :catch_4a
    move-exception v0

    .line 1251
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ": can\'t bring interface down - "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1257
    :cond_62
    :goto_62
    iget-object v0, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkAgent:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;

    if-nez v0, :cond_6c

    .line 1258
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    goto :goto_6f

    .line 1260
    :cond_6c
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;->reconfigureAgentAsDisconnected()V

    :goto_6f
    return-void
.end method


# virtual methods
.method public createAllInterfaces()V
    .registers 6

    .line 248
    const-string v0, "createAllInterfaces"

    const-string v1, "WifiAwareDataPathStMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCapabilities()Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    if-nez v0, :cond_15

    .line 251
    const-string p0, "createAllInterfaces: capabilities aren\'t initialized yet!"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_15
    const/4 v0, 0x0

    .line 255
    :goto_16
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCapabilities()Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v2

    iget v2, v2, Lcom/android/server/wifi/aware/Capabilities;->maxNdiInterfaces:I

    if-ge v0, v2, :cond_5e

    .line 256
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "aware_data"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 257
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_56

    .line 258
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createAllInterfaces(): interface already up, "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", possibly failed to delete - deleting/creating again to be safe"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->deleteDataPathInterface(Ljava/lang/String;)V

    .line 263
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 266
    :cond_56
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->createDataPathInterface(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    :cond_5e
    return-void
.end method

.method public deleteAllInterfaces()V
    .registers 4

    .line 274
    const-string v0, "deleteAllInterfaces"

    const-string v1, "WifiAwareDataPathStMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onAwareDownCleanupDataPaths()V

    .line 277
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCapabilities()Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    if-nez v0, :cond_18

    .line 278
    const-string p0, "deleteAllInterfaces: capabilities aren\'t initialized yet!"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_18
    const/4 v0, 0x0

    .line 282
    :goto_19
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCapabilities()Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v1

    iget v1, v1, Lcom/android/server/wifi/aware/Capabilities;->maxNdiInterfaces:I

    if-ge v0, v1, :cond_39

    .line 283
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "aware_data"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 284
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->deleteDataPathInterface(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    :cond_39
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 2005
    const-string v0, "WifiAwareDataPathStateManager:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2006
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mInterfaces: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2007
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mUsedNdis: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mUsedNdis:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2008
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  sNetworkCapabilitiesFilter: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sNetworkCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2009
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mNetworkRequestsCache: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2010
    const-string v0, "  mNetworkFactory:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2011
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 3

    .line 197
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    .line 198
    sput-boolean p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    return-void
.end method

.method public getAvailableNdi()Ljava/lang/String;
    .registers 4

    .line 1360
    new-instance v0, Ljava/util/TreeSet;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    .line 1361
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    .line 1362
    iget-object v2, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    if-nez v2, :cond_22

    goto :goto_11

    .line 1365
    :cond_22
    invoke-interface {v0, v2}, Ljava/util/SortedSet;->remove(Ljava/lang/Object;)Z

    goto :goto_11

    .line 1367
    :cond_26
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mUsedNdis:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1368
    invoke-interface {v0, v2}, Ljava/util/SortedSet;->remove(Ljava/lang/Object;)Z

    goto :goto_2c

    .line 1370
    :cond_3c
    invoke-interface {v0}, Ljava/util/SortedSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_54

    .line 1371
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mUsedNdis:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/SortedSet;->first()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1372
    invoke-interface {v0}, Ljava/util/SortedSet;->first()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_54
    const/4 p0, 0x0

    return-object p0
.end method

.method public getNumOfNdps()I
    .registers 5

    .line 206
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    .line 207
    iget v2, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v3, 0x68

    if-eq v2, v3, :cond_b

    .line 208
    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_b

    :cond_25
    return v0
.end method

.method public handleDataPathTimeout(I)V
    .registers 11

    .line 931
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "handleDataPathTimeout: networkSpecifier="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getNetworkRequestByNdpId(I)Ljava/util/Map$Entry;

    move-result-object v0

    if-nez v0, :cond_33

    .line 937
    sget-boolean p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz p0, :cond_75

    .line 938
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "handleDataPathTimeout: network request not found for networkSpecifier="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 944
    :cond_33
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    .line 945
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    .line 946
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 947
    invoke-virtual {v3}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->isOutOfBand()Z

    move-result v4

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v5, v3, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    iget-wide v6, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->startTimestamp:J

    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v8, v1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    const/4 v3, 0x1

    .line 946
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordNdpStatus(IZIJI)V

    .line 949
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    .line 950
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 951
    iget-object p1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    if-eqz p1, :cond_75

    .line 952
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    .line 953
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    iget-object p1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p0, 0x68

    .line 954
    iput p0, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    :cond_75
    return-void
.end method

.method public onAwareDownCleanupDataPaths()V
    .registers 4

    .line 912
    const-string v0, "WifiAwareDataPathStMgr"

    const-string v1, "onAwareDownCleanupDataPaths"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 914
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    .line 915
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 916
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 917
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    const/16 v2, 0x68

    .line 918
    iput v2, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    .line 919
    invoke-direct {p0, v1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->tearDownInterfaceIfPossible(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    .line 920
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_11

    :cond_2e
    return-void
.end method

.method public onDataPathConfirm(I[BZI[BLjava/util/List;)Z
    .registers 19

    move/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    .line 602
    iget-boolean v5, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const/4 v6, 0x0

    const-string v7, "WifiAwareDataPathStMgr"

    if-eqz v5, :cond_53

    .line 603
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "onDataPathConfirm: ndpId="

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", mac="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 604
    invoke-static {p2}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", accept="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, ", reason="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", message.length="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v3, :cond_40

    move v8, v6

    goto :goto_41

    .line 606
    :cond_40
    array-length v8, v3

    :goto_41
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", channelInfo="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 603
    invoke-static {v7, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    :cond_53
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getNetworkRequestByNdpId(I)Ljava/util/Map$Entry;

    move-result-object v5

    if-nez v5, :cond_72

    .line 613
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onDataPathConfirm: network request not found for ndpId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p3, :cond_71

    .line 615
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    :cond_71
    return v6

    .line 620
    :cond_72
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 621
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    .line 622
    iget-object v9, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v9, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    .line 625
    iget v10, v9, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->state:I

    const/16 v11, 0x6b

    if-ne v10, v11, :cond_16b

    iget v10, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v11, 0x68

    if-ne v10, v11, :cond_94

    goto/16 :goto_16b

    :cond_94
    const/4 v10, 0x1

    if-eqz p3, :cond_129

    .line 640
    iput-object p2, v9, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerDataMac:[B

    const/16 v1, 0x6c

    .line 641
    iput v1, v9, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->state:I

    .line 642
    iput-object v4, v9, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->channelInfos:Ljava/util/List;

    const/16 v1, 0x65

    .line 643
    iput v1, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    .line 646
    iget-object v1, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkAgent:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;

    if-nez v1, :cond_e3

    invoke-direct {p0, v5}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->isInterfaceUpAndUsedByAnotherNdp(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)Z

    move-result v1

    if-nez v1, :cond_e3

    .line 648
    :try_start_ad
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    iget-object v2, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/util/NetdWrapper;->setInterfaceUp(Ljava/lang/String;)V

    .line 649
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    iget-object v2, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/util/NetdWrapper;->enableIpv6(Ljava/lang/String;)V
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_ad .. :try_end_bb} :catch_bc

    goto :goto_fa

    :catch_bc
    move-exception v0

    .line 651
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDataPathConfirm: ACCEPT nnri="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ": can\'t configure network - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 654
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    .line 655
    iget-object p1, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    if-eqz p1, :cond_e2

    .line 656
    invoke-direct {p0, v5}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->declareUnfullfillable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    :cond_e2
    return v10

    .line 661
    :cond_e3
    sget-boolean p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz p1, :cond_fa

    .line 662
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "onDataPathConfirm: interface already configured: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    :cond_fa
    :goto_fa
    iget-object p1, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget p1, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    if-nez p1, :cond_119

    .line 671
    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData;->parseTlv([B)Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;

    move-result-object p1

    if-eqz p1, :cond_119

    .line 673
    iget v1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->port:I

    if-eqz v1, :cond_10c

    .line 674
    iput v1, v9, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerPort:I

    .line 676
    :cond_10c
    iget v1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->transportProtocol:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_113

    .line 677
    iput v1, v9, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerTransportProtocol:I

    .line 679
    :cond_113
    iget-object p1, p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->ipv6Override:[B

    if-eqz p1, :cond_119

    .line 680
    iput-object p1, v9, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6Override:[B

    .line 685
    :cond_119
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->startValidationTimestamp:J

    .line 686
    invoke-virtual {v8}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->isOutOfBand()Z

    move-result p1

    invoke-direct {p0, v5, v9, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->handleAddressValidation(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;Z[B)V

    goto :goto_16a

    .line 688
    :cond_129
    sget-boolean v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz v0, :cond_146

    .line 689
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onDataPathConfirm: data-path for networkSpecifier="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " rejected - reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    :cond_146
    iget-object v0, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 693
    iget-object p1, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    if-eqz p1, :cond_159

    .line 694
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {p1, v8}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 695
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {p1, v5}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    .line 697
    :cond_159
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v8}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->isOutOfBand()Z

    move-result v2

    iget v3, v8, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    iget-wide v4, v9, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->startTimestamp:J

    iget v6, v8, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    move/from16 v1, p4

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordNdpStatus(IZIJI)V

    :goto_16a
    return v10

    .line 627
    :cond_16b
    :goto_16b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onDataPathConfirm: invalid state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    iget-object v0, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 629
    iget-object v0, v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    if-eqz v0, :cond_191

    .line 630
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v0, v8}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 631
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {v0, v5}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    :cond_191
    if-eqz p3, :cond_198

    .line 634
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    :cond_198
    return v6
.end method

.method public onDataPathEnd(I)V
    .registers 6

    .line 844
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_17

    .line 845
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onDataPathEnd: ndpId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 848
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->cleanNetworkValidationTask(I)V

    .line 851
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getNetworkRequestByNdpId(I)Ljava/util/Map$Entry;

    move-result-object v0

    if-nez v0, :cond_36

    .line 853
    sget-boolean p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz p0, :cond_60

    .line 854
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "onDataPathEnd: network request not found for ndpId="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 858
    :cond_36
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    .line 859
    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    .line 860
    iget-object v3, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v3, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 862
    iget p1, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->state:I

    const/16 v3, 0x6c

    if-ne p1, v3, :cond_56

    .line 863
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iget-wide v2, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->startTimestamp:J

    invoke-virtual {p1, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordNdpSessionDuration(J)V

    .line 865
    :cond_56
    iget-object p1, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    if-nez p1, :cond_61

    iget p1, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v2, 0x68

    if-eq p1, v2, :cond_61

    :cond_60
    return-void

    .line 869
    :cond_61
    iget-object p1, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-nez p1, :cond_7a

    .line 870
    invoke-direct {p0, v1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->tearDownInterfaceIfPossible(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    .line 871
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 872
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->tickleConnectivityIfWaiting()V

    .line 874
    :cond_7a
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getNumOfNdps()I

    move-result p1

    if-lez p1, :cond_82

    const/4 p1, 0x1

    goto :goto_83

    :cond_82
    const/4 p1, 0x0

    .line 875
    :goto_83
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->updateAwareConnected(Z)V

    return-void
.end method

.method public onDataPathInitiateFail(Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;I)V
    .registers 12

    .line 368
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_1f

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onDataPathInitiateFail: networkSpecifier="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", reason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    if-nez v0, :cond_3b

    .line 376
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onDataPathInitiateFail: network request not found for networkSpecifier="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 380
    :cond_3b
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    .line 382
    iget v2, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v3, 0x66

    if-eq v2, v3, :cond_59

    .line 384
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onDataPathInitiateFail: network request in incorrect state: state="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    :cond_59
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->isOutOfBand()Z

    move-result v4

    iget v5, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 389
    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v6

    iget v8, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    move v3, p2

    .line 388
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordNdpStatus(IZIJI)V

    return-void
.end method

.method public onDataPathInitiateSuccess(Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;I)Z
    .registers 8

    .line 327
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_1f

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onDataPathInitiateSuccess: networkSpecifier="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", ndpId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    const/4 v2, 0x0

    if-nez v0, :cond_41

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onDataPathInitiateSuccess: network request not found for networkSpecifier="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    return v2

    .line 341
    :cond_41
    iget v3, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v4, 0x66

    if-eq v3, v4, :cond_68

    .line 343
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onDataPathInitiateSuccess: network request in incorrect state: state="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    .line 346
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->declareUnfullfillable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    return v2

    .line 351
    :cond_68
    new-instance p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;-><init>(I)V

    const/16 p1, 0x6b

    .line 352
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->state:I

    .line 353
    iget-object p1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerDiscoveryMac:[B

    .line 354
    iget-object p1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {p1, p2, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 p0, 0x69

    .line 356
    iput p0, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/4 p0, 0x1

    return p0
.end method

.method public onDataPathRequest(I[BI[B)Z
    .registers 21

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v7, p2

    move/from16 v2, p3

    .line 406
    iget-boolean v3, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const-string v4, ", mac="

    const-string v5, "WifiAwareDataPathStMgr"

    if-eqz v3, :cond_37

    .line 407
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "onDataPathRequest: pubSubId="

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 408
    invoke-static {v7}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v6

    .line 407
    invoke-static {v6}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", ndpId="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    :cond_37
    invoke-direct {v0, v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getNetworkRequestByNdpId(I)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v13, 0x1

    if-eqz v3, :cond_83

    .line 416
    sget-boolean v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz v0, :cond_53

    .line 417
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onDataPathRequest: initiator-side indication for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    :cond_53
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    .line 423
    invoke-static/range {p4 .. p4}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData;->parseTlv([B)Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;

    move-result-object v1

    if-nez v0, :cond_6d

    .line 426
    const-string v0, "onDataPathRequest: initiator-side ndpInfo is null?!"

    invoke-static {v5, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v13

    :cond_6d
    if-eqz v1, :cond_82

    .line 430
    iget v2, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->port:I

    if-eqz v2, :cond_75

    .line 431
    iput v2, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerPort:I

    .line 433
    :cond_75
    iget v2, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->transportProtocol:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_7c

    .line 434
    iput v2, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerTransportProtocol:I

    .line 436
    :cond_7c
    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->ipv6Override:[B

    if-eqz v1, :cond_82

    .line 437
    iput-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6Override:[B

    :cond_82
    return v13

    :cond_83
    const/4 v3, 0x0

    const/4 v6, 0x0

    move v9, v3

    move-object v8, v6

    .line 446
    :goto_87
    iget-object v10, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v10}, Landroid/util/ArrayMap;->size()I

    move-result v10

    if-ge v9, v10, :cond_d1

    .line 447
    iget-object v10, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v10, v9}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    .line 457
    iget v11, v10, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->pubSubId:I

    if-eqz v11, :cond_9e

    if-eq v11, v1, :cond_9e

    goto :goto_ce

    .line 461
    :cond_9e
    iget-object v11, v10, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    if-eqz v11, :cond_ba

    .line 462
    invoke-static {v11, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v11

    if-eqz v11, :cond_ce

    iget v11, v10, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v12, 0x67

    if-ne v11, v12, :cond_ce

    .line 465
    iget-object v6, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v6, v9}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    move-object v14, v10

    :goto_b8
    move-object v15, v8

    goto :goto_d3

    .line 473
    :cond_ba
    iget v11, v10, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v12, 0x64

    if-eq v11, v12, :cond_ce

    const/16 v12, 0x68

    if-eq v11, v12, :cond_ce

    .line 478
    iget-object v6, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v6, v9}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    move-object v8, v6

    move-object v6, v10

    :cond_ce
    :goto_ce
    add-int/lit8 v9, v9, 0x1

    goto :goto_87

    :cond_d1
    move-object v14, v6

    goto :goto_b8

    :goto_d3
    if-nez v14, :cond_10c

    .line 484
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "onDataPathRequest: can\'t find a request with specified pubSubId="

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    invoke-static {v7}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 484
    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    sget-boolean v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz v1, :cond_10b

    .line 487
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDataPathRequest: network request cache = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10b
    return v3

    .line 492
    :cond_10c
    iget-object v1, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    if-nez v1, :cond_116

    .line 493
    invoke-direct {v0, v14}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->selectInterfaceForRequest(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    .line 495
    :cond_116
    iget-object v1, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    if-nez v1, :cond_156

    .line 496
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onDataPathRequest: request "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " no interface available"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v7, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v9, v7, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->peerId:I

    iget-object v3, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v10, v3, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->clientId:I

    iget-object v3, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v11, v3, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    const/4 v12, 0x0

    const/4 v2, 0x0

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v8, p2

    move/from16 v3, p3

    invoke-virtual/range {v1 .. v12}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->respondToDataPathRequest(ZILjava/lang/String;[BZLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;[BIIILandroid/net/wifi/aware/AwareDataPathRequest;)V

    .line 501
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {v1, v15}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 502
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {v0, v14}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    return v13

    .line 506
    :cond_156
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    invoke-direct {v1, v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;-><init>(I)V

    const/16 v3, 0x6d

    .line 507
    iput v3, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->state:I

    .line 508
    iput-object v7, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerDiscoveryMac:[B

    .line 509
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->startTimestamp:J

    .line 510
    iget-object v3, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/16 v1, 0x69

    .line 512
    iput v1, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    .line 513
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    iget-object v1, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v1, v1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->port:I

    iget-object v4, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v4, v4, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->transportProtocol:I

    .line 514
    invoke-static {v1, v4}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData;->buildTlv(II)[B

    move-result-object v4

    iget-object v1, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 516
    invoke-virtual {v1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->isOutOfBand()Z

    move-result v5

    iget-object v6, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v8, v6, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->peerId:I

    iget-object v1, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v9, v1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->clientId:I

    iget-object v1, v14, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v10, v1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    const/4 v11, 0x0

    const/4 v1, 0x1

    .line 513
    invoke-virtual/range {v0 .. v11}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->respondToDataPathRequest(ZILjava/lang/String;[BZLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;[BIIILandroid/net/wifi/aware/AwareDataPathRequest;)V

    return v13
.end method

.method public onDataPathSchedUpdate([BLjava/util/List;Ljava/util/List;)V
    .registers 9

    .line 884
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_2f

    .line 885
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onDataPathSchedUpdate: peerMac="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", ndpIds="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", channelInfo="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    :cond_2f
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_33
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ab

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 891
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getNetworkRequestByNdpId(I)Ljava/util/Map$Entry;

    move-result-object v2

    .line 892
    const-string v3, "onDataPathSchedUpdate: ndpId="

    if-nez v2, :cond_60

    .line 893
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " - not found"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_33

    .line 896
    :cond_60
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    iget-object v2, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    .line 897
    iget-object v4, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerDiscoveryMac:[B

    invoke-static {p1, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_a8

    .line 898
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", report NMI="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 899
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " doesn\'t match NDP NMI="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerDiscoveryMac:[B

    .line 900
    invoke-static {v0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 898
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_33

    .line 904
    :cond_a8
    iput-object p3, v2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->channelInfos:Ljava/util/List;

    goto :goto_33

    :cond_ab
    return-void
.end method

.method public onInterfaceCreated(Ljava/lang/String;)V
    .registers 5

    .line 292
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_17

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onInterfaceCreated: interfaceName="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    :cond_17
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onInterfaceCreated: already contains interface -- "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    :cond_30
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onInterfaceDeleted(Ljava/lang/String;)V
    .registers 5

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInterfaceDeleted: interfaceName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareDataPathStMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onInterfaceDeleted: interface not on list -- "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    :cond_2c
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mInterfaces:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 314
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mUsedNdis:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRespondToDataPathRequest(IZI)Z
    .registers 16

    .line 532
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_1f

    .line 533
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onRespondToDataPathRequest: ndpId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", success="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    :cond_1f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->getNetworkRequestByNdpId(I)Ljava/util/Map$Entry;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_4f

    .line 539
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onRespondToDataPathRequest: can\'t find a request with specified ndpId="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    sget-boolean p1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz p1, :cond_4e

    .line 542
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onRespondToDataPathRequest: network request cache = "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4e
    return v2

    .line 548
    :cond_4f
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 549
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    .line 550
    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v4, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    .line 551
    const-string v5, "onRespondToDataPathRequest: request "

    if-nez p2, :cond_a6

    .line 552
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " failed responding"

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    .line 555
    iget-object p2, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 556
    iget-object p1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    if-eqz p1, :cond_93

    .line 557
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {p1, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 558
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    .line 560
    :cond_93
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    invoke-virtual {v3}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->isOutOfBand()Z

    move-result v7

    iget-object p0, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v8, p0, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    iget-wide v9, v4, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->startTimestamp:J

    iget v11, v3, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    move v6, p3

    invoke-virtual/range {v5 .. v11}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordNdpStatus(IZIJI)V

    return v2

    .line 565
    :cond_a6
    iget p2, v4, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->state:I

    const/16 p3, 0x6d

    if-ne p2, p3, :cond_b9

    iget p2, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 p3, 0x68

    if-ne p2, p3, :cond_b3

    goto :goto_b9

    :cond_b3
    const/16 p0, 0x6b

    .line 578
    iput p0, v4, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->state:I

    const/4 p0, 0x1

    return p0

    .line 567
    :cond_b9
    :goto_b9
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " is incorrect state="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mMgr:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(I)V

    .line 570
    iget-object p2, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 571
    iget-object p1, v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    if-eqz p1, :cond_ea

    .line 572
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkRequestsCache:Landroid/util/ArrayMap;

    invoke-virtual {p1, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 573
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;->letAppKnowThatRequestsAreUnavailable(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;)V

    :cond_ea
    return v2
.end method

.method public releaseNdi(Ljava/lang/String;)V
    .registers 3

    .line 1382
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1385
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mUsedNdis:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public start(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/WifiLockManager;)V
    .registers 10

    .line 176
    sget-boolean v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sVdbg:Z

    if-eqz v0, :cond_b

    const-string v0, "WifiAwareDataPathStMgr"

    const-string v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    :cond_b
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mContext:Landroid/content/Context;

    .line 179
    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mAwareMetrics:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    .line 180
    iput-object p4, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 181
    iput-object p5, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mPermissionsWrapper:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    .line 182
    iput-object p7, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mWifiLockManager:Lcom/android/server/wifi/WifiLockManager;

    .line 183
    iput-object p6, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    .line 184
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mLooper:Landroid/os/Looper;

    .line 185
    new-instance p3, Landroid/os/Handler;

    iget-object p4, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mLooper:Landroid/os/Looper;

    invoke-direct {p3, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mHandler:Landroid/os/Handler;

    .line 187
    new-instance p3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    sget-object p4, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->sNetworkCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    invoke-direct {p3, p0, p2, p1, p4}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;-><init>(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;)V

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    const/4 p1, 0x1

    .line 188
    invoke-virtual {p3, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->setScoreFilter(I)V

    .line 189
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->mNetworkFactory:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkFactory;

    invoke-virtual {p0}, Lcom/android/wifi/x/android/net/NetworkFactory;->register()V

    return-void
.end method
