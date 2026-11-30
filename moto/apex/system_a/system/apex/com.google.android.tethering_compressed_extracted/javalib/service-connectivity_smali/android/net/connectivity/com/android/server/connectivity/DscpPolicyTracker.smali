.class public Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;
.super Ljava/lang/Object;
.source "DscpPolicyTracker.java"


# static fields
.field private static final IPV4_POLICY_MAP_PATH:Ljava/lang/String;

.field private static final IPV6_POLICY_MAP_PATH:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "DscpPolicyTracker"


# instance fields
.field private mAttachedIfaces:Ljava/util/Set;

.field private final mBpfDscpIpv4Policies:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

.field private final mBpfDscpIpv6Policies:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

.field private final mHaveProgram:Z

.field private final mIfaceIndexToPolicyIdBpfMapIndex:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 57
    const-string v0, "dscpPolicy_ipv4_dscp_policies"

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->makeMapPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->IPV4_POLICY_MAP_PATH:Ljava/lang/String;

    .line 59
    const-string v0, "dscpPolicy_ipv6_dscp_policies"

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->makeMapPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->IPV6_POLICY_MAP_PATH:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    const-string v0, "/sys/fs/bpf/net_shared/prog_dscpPolicy_schedcls_set_dscp_ether"

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/TcUtils;->isBpfProgramUsable(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mHaveProgram:Z

    .line 88
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mAttachedIfaces:Ljava/util/Set;

    .line 89
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mIfaceIndexToPolicyIdBpfMapIndex:Ljava/util/HashMap;

    .line 90
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->IPV4_POLICY_MAP_PATH:Ljava/lang/String;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v3, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;

    invoke-direct {v0, v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mBpfDscpIpv4Policies:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    .line 92
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->IPV6_POLICY_MAP_PATH:Ljava/lang/String;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v3, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;

    invoke-direct {v0, v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mBpfDscpIpv6Policies:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    return-void
.end method

.method private addDscpPolicyInternal(Landroid/net/DscpPolicy;I)I
    .registers 16

    .line 167
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mIfaceIndexToPolicyIdBpfMapIndex:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseIntArray;

    if-nez v0, :cond_15

    .line 169
    new-instance v0, Landroid/util/SparseIntArray;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/util/SparseIntArray;-><init>(I)V

    .line 176
    :cond_15
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getPolicyId()I

    move-result v1

    invoke-direct {p0, v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->findIndex(II)I

    move-result v1

    const/4 v2, -0x1

    const/4 v10, 0x3

    if-ne v1, v2, :cond_22

    return v10

    .line 184
    :cond_22
    :try_start_22
    invoke-direct/range {p0 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->matchesIpv4(Landroid/net/DscpPolicy;)Z

    move-result v2

    if-eqz v2, :cond_56

    .line 185
    iget-object v11, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mBpfDscpIpv4Policies:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    new-instance v12, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v12, v1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;

    .line 187
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getSourceAddress()Ljava/net/InetAddress;

    move-result-object v3

    .line 188
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getDestinationAddress()Ljava/net/InetAddress;

    move-result-object v4

    .line 189
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getSourcePort()I

    move-result v6

    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getDestinationPortRange()Landroid/util/Range;

    move-result-object v7

    .line 190
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getProtocol()I

    move-result v8

    int-to-short v8, v8

    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getDscpValue()I

    move-result v9

    int-to-byte v9, v9

    move v5, p2

    invoke-direct/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;-><init>(Ljava/net/InetAddress;Ljava/net/InetAddress;IILandroid/util/Range;SB)V

    .line 185
    invoke-virtual {v11, v12, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->insertOrReplaceEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)Z

    goto :goto_56

    :catch_53
    move-exception v0

    move-object p0, v0

    goto :goto_98

    .line 195
    :cond_56
    :goto_56
    invoke-direct/range {p0 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->matchesIpv6(Landroid/net/DscpPolicy;)Z

    move-result v2

    if-eqz v2, :cond_86

    .line 196
    iget-object v11, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mBpfDscpIpv6Policies:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    new-instance v12, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v12, v1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;

    .line 198
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getSourceAddress()Ljava/net/InetAddress;

    move-result-object v3

    .line 199
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getDestinationAddress()Ljava/net/InetAddress;

    move-result-object v4

    .line 200
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getSourcePort()I

    move-result v6

    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getDestinationPortRange()Landroid/util/Range;

    move-result-object v7

    .line 201
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getProtocol()I

    move-result v5

    int-to-short v8, v5

    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getDscpValue()I

    move-result v5

    int-to-byte v9, v5

    move v5, p2

    invoke-direct/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;-><init>(Ljava/net/InetAddress;Ljava/net/InetAddress;IILandroid/util/Range;SB)V

    .line 196
    invoke-virtual {v11, v12, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->insertOrReplaceEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)Z

    .line 204
    :cond_86
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getPolicyId()I

    move-result p1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 208
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mIfaceIndexToPolicyIdBpfMapIndex:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_96
    .catch Landroid/system/ErrnoException; {:try_start_22 .. :try_end_96} :catch_53

    const/4 p0, 0x0

    return p0

    .line 210
    :goto_98
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    const-string v0, "Failed to insert policy into map: "

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v10
.end method

.method private attachProgram(Ljava/lang/String;)Z
    .registers 7

    .line 335
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mHaveProgram:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 337
    :cond_6
    :try_start_6
    invoke-static {p1}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v0

    .line 338
    invoke-virtual {v0}, Ljava/net/NetworkInterface;->getIndex()I

    move-result v0

    sget v2, Landroid/system/OsConstants;->ETH_P_ALL:I

    int-to-short v2, v2

    const-string v3, "/sys/fs/bpf/net_shared/prog_dscpPolicy_schedcls_set_dscp_ether"

    const/4 v4, 0x5

    invoke-static {v0, v1, v4, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/TcUtils;->tcFilterAddDevBpf(IZSSLjava/lang/String;)V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_17} :catch_1e

    .line 344
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mAttachedIfaces:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x1

    return p0

    :catch_1e
    move-exception p0

    .line 341
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to attach to TC on "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private findIndex(II)I
    .registers 4

    .line 114
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mIfaceIndexToPolicyIdBpfMapIndex:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/util/SparseIntArray;

    const/4 v0, -0x1

    if-eqz p2, :cond_16

    .line 116
    invoke-virtual {p2, p1, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    if-eq p1, v0, :cond_16

    return p1

    .line 122
    :cond_16
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->getFirstFreeIndex()I

    move-result p0

    const/16 p1, 0x10

    if-lt p0, p1, :cond_1f

    return v0

    :cond_1f
    return p0
.end method

.method private getFirstFreeIndex()I
    .registers 3

    .line 104
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mIfaceIndexToPolicyIdBpfMapIndex:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    :goto_a
    const/16 v0, 0x10

    if-ge v1, v0, :cond_18

    .line 106
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->isUnusedIndex(I)Z

    move-result v0

    if-eqz v0, :cond_15

    return v1

    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_18
    return v0
.end method

.method private getIfaceIndex(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I
    .registers 5

    .line 153
    iget-object p0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {p0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    .line 156
    :try_start_6
    invoke-static {p0}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object p0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_a} :catch_b

    goto :goto_28

    :catch_b
    move-exception p1

    .line 158
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to get iface index for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :goto_28
    if-eqz p0, :cond_2f

    .line 161
    invoke-virtual {p0}, Ljava/net/NetworkInterface;->getIndex()I

    move-result p0

    goto :goto_30

    :cond_2f
    const/4 p0, 0x0

    :goto_30
    return p0
.end method

.method private isEthernet(Ljava/lang/String;)Z
    .registers 3

    .line 219
    :try_start_0
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/TcUtils;->isEthernet(Ljava/lang/String;)Z

    move-result p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    move-exception p0

    .line 221
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    const-string v0, "Failed to check ether type"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method private isUnusedIndex(I)Z
    .registers 3

    .line 97
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mIfaceIndexToPolicyIdBpfMapIndex:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseIntArray;

    .line 98
    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    move-result v0

    if-ltz v0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method private static makeMapPath(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/sys/fs/bpf/net_shared/map_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_map"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private matchesIpv4(Landroid/net/DscpPolicy;)Z
    .registers 2

    .line 139
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getDestinationAddress()Ljava/net/InetAddress;

    move-result-object p0

    if-eqz p0, :cond_e

    .line 140
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getDestinationAddress()Ljava/net/InetAddress;

    move-result-object p0

    instance-of p0, p0, Ljava/net/Inet4Address;

    if-eqz p0, :cond_1d

    .line 141
    :cond_e
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getSourceAddress()Ljava/net/InetAddress;

    move-result-object p0

    if-eqz p0, :cond_1f

    .line 142
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getSourceAddress()Ljava/net/InetAddress;

    move-result-object p0

    instance-of p0, p0, Ljava/net/Inet4Address;

    if-eqz p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method private matchesIpv6(Landroid/net/DscpPolicy;)Z
    .registers 2

    .line 146
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getDestinationAddress()Ljava/net/InetAddress;

    move-result-object p0

    if-eqz p0, :cond_e

    .line 147
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getDestinationAddress()Ljava/net/InetAddress;

    move-result-object p0

    instance-of p0, p0, Ljava/net/Inet6Address;

    if-eqz p0, :cond_1d

    .line 148
    :cond_e
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getSourceAddress()Ljava/net/InetAddress;

    move-result-object p0

    if-eqz p0, :cond_1f

    .line 149
    invoke-virtual {p1}, Landroid/net/DscpPolicy;->getSourceAddress()Ljava/net/InetAddress;

    move-result-object p0

    instance-of p0, p0, Ljava/net/Inet6Address;

    if-eqz p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method private removePolicyFromMap(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;IIZ)V
    .registers 8

    .line 268
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mBpfDscpIpv4Policies:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v1, p3}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;->NONE:Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyValue;

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->replaceEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V

    .line 269
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mBpfDscpIpv6Policies:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v1, p3}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->replaceEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_16
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_16} :catch_18

    const/4 p3, 0x4

    goto :goto_21

    :catch_18
    move-exception p3

    .line 272
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    const-string v1, "Failed to delete policy from map: "

    invoke-static {v0, v1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p3, 0x5

    :goto_21
    if-eqz p4, :cond_26

    .line 276
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->sendStatus(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    :cond_26
    return-void
.end method

.method private sendStatus(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V
    .registers 4

    .line 132
    :try_start_0
    iget-object p0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p2, p3}, Landroid/net/INetworkAgent;->onDscpPolicyStatusUpdated(II)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 134
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    const-string p2, "Failed update policy status: "

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public addDscpPolicy(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/DscpPolicy;)V
    .registers 6

    .line 235
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_18

    .line 237
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    const-string v2, "DSCP policies are not supported on null interfaces."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    invoke-virtual {p2}, Landroid/net/DscpPolicy;->getPolicyId()I

    move-result p2

    invoke-direct {p0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->sendStatus(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void

    .line 241
    :cond_18
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->isEthernet(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 242
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    const-string v2, "DSCP policies are not supported on raw IP interfaces."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    invoke-virtual {p2}, Landroid/net/DscpPolicy;->getPolicyId()I

    move-result p2

    invoke-direct {p0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->sendStatus(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void

    .line 246
    :cond_2d
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mAttachedIfaces:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4b

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->attachProgram(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4b

    .line 247
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    const-string v1, "Unable to attach program"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    invoke-virtual {p2}, Landroid/net/DscpPolicy;->getPolicyId()I

    move-result p2

    const/4 v0, 0x3

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->sendStatus(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void

    .line 253
    :cond_4b
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->getIfaceIndex(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result v0

    if-nez v0, :cond_60

    .line 255
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    const-string v2, "Iface index is invalid"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    invoke-virtual {p2}, Landroid/net/DscpPolicy;->getPolicyId()I

    move-result p2

    invoke-direct {p0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->sendStatus(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void

    .line 260
    :cond_60
    invoke-direct {p0, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->addDscpPolicyInternal(Landroid/net/DscpPolicy;I)I

    move-result v0

    .line 261
    invoke-virtual {p2}, Landroid/net/DscpPolicy;->getPolicyId()I

    move-result p2

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->sendStatus(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void
.end method

.method public detachProgram(Ljava/lang/String;)V
    .registers 6

    .line 353
    :try_start_0
    invoke-static {p1}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 355
    invoke-virtual {v0}, Ljava/net/NetworkInterface;->getIndex()I

    move-result v0

    sget v1, Landroid/system/OsConstants;->ETH_P_ALL:I

    int-to-short v1, v1

    const/4 v2, 0x0

    const/4 v3, 0x5

    invoke-static {v0, v2, v3, v1}, Landroid/net/connectivity/com/android/net/module/util/TcUtils;->tcFilterDelDev(IZSS)V

    goto :goto_15

    :catch_13
    move-exception p0

    goto :goto_1b

    .line 357
    :cond_15
    :goto_15
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mAttachedIfaces:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1a} :catch_13

    return-void

    .line 359
    :goto_1b
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to detach to TC on "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removeAllDscpPolicies(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Z)V
    .registers 7

    .line 312
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mAttachedIfaces:Ljava/util/Set;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_15

    if-eqz p2, :cond_27

    .line 316
    invoke-direct {p0, p1, v1, v1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->sendStatus(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void

    .line 321
    :cond_15
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mIfaceIndexToPolicyIdBpfMapIndex:Ljava/util/HashMap;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->getIfaceIndex(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseIntArray;

    if-nez v0, :cond_28

    :cond_27
    return-void

    .line 323
    :cond_28
    :goto_28
    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_3c

    .line 324
    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    invoke-direct {p0, p1, v2, v3, p2}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->removePolicyFromMap(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;IIZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 327
    :cond_3c
    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 328
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->detachProgram(Ljava/lang/String;)V

    return-void
.end method

.method public removeDscpPolicy(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V
    .registers 7

    .line 284
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mAttachedIfaces:Ljava/util/Set;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x5

    if-nez v0, :cond_13

    .line 286
    invoke-direct {p0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->sendStatus(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void

    .line 290
    :cond_13
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->mIfaceIndexToPolicyIdBpfMapIndex:Ljava/util/HashMap;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->getIfaceIndex(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseIntArray;

    if-nez v0, :cond_26

    goto :goto_5f

    :cond_26
    const/4 v2, -0x1

    .line 293
    invoke-virtual {v0, p2, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v3

    if-ne v3, v2, :cond_49

    .line 295
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Policy "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not exist in map."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    invoke-direct {p0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->sendStatus(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void

    :cond_49
    const/4 v1, 0x1

    .line 300
    invoke-direct {p0, p1, p2, v3, v1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->removePolicyFromMap(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;IIZ)V

    .line 301
    invoke-virtual {v0, p2}, Landroid/util/SparseIntArray;->delete(I)V

    .line 303
    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result p2

    if-nez p2, :cond_5f

    .line 304
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->detachProgram(Ljava/lang/String;)V

    :cond_5f
    :goto_5f
    return-void
.end method
