.class public Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.source "RtNetlinkNeighborMessage.java"


# instance fields
.field private mCacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;

.field private mDestination:Ljava/net/InetAddress;

.field private mLinkLayerAddr:[B

.field private mNdmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;

.field private mNumProbes:I


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V
    .registers 3

    .line 245
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    const/4 p1, 0x0

    .line 246
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNdmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;

    .line 247
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mDestination:Ljava/net/InetAddress;

    .line 248
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mLinkLayerAddr:[B

    const/4 v0, 0x0

    .line 249
    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNumProbes:I

    .line 250
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mCacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;

    return-void
.end method

.method public static parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;
    .registers 5

    .line 62
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 64
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;

    move-result-object p0

    iput-object p0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNdmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;

    if-nez p0, :cond_f

    const/4 p0, 0x0

    return-object p0

    .line 70
    :cond_f
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    const/4 v1, 0x1

    .line 71
    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v1

    if-eqz v1, :cond_20

    .line 73
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInetAddress()Ljava/net/InetAddress;

    move-result-object v1

    iput-object v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mDestination:Ljava/net/InetAddress;

    .line 76
    :cond_20
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v1, 0x2

    .line 77
    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v1

    if-eqz v1, :cond_2e

    .line 79
    iget-object v1, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    iput-object v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mLinkLayerAddr:[B

    .line 82
    :cond_2e
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v1, 0x4

    .line 83
    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v1

    if-eqz v1, :cond_3f

    const/4 v2, 0x0

    .line 85
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInt(I)I

    move-result v1

    iput v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNumProbes:I

    .line 88
    :cond_3f
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v1, 0x3

    .line 89
    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v1

    if-eqz v1, :cond_53

    .line 91
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;

    move-result-object v1

    iput-object v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mCacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;

    .line 95
    :cond_53
    iget-object v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v1, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    add-int/lit8 v1, v1, -0x1c

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result v1

    .line 97
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-ge v2, v1, :cond_6b

    .line 98
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0

    :cond_6b
    add-int/2addr p0, v1

    .line 100
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 6

    .line 313
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mDestination:Ljava/net/InetAddress;

    const-string v1, ""

    if-nez v0, :cond_8

    move-object v0, v1

    goto :goto_c

    :cond_8
    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    .line 314
    :goto_c
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "RtNetlinkNeighborMessage{ nlmsghdr{"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 316
    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    if-nez v3, :cond_19

    move-object v3, v1

    goto :goto_23

    :cond_19
    sget v4, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v3

    :goto_23
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "}, ndmsg{"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNdmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;

    if-nez v3, :cond_31

    move-object v3, v1

    goto :goto_35

    :cond_31
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdMsg;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_35
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "}, destination{"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "} linklayeraddr{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mLinkLayerAddr:[B

    .line 319
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->hexify([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "} probes{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNumProbes:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "} cacheinfo{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mCacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;

    if-nez p0, :cond_62

    goto :goto_66

    :cond_62
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_66
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
