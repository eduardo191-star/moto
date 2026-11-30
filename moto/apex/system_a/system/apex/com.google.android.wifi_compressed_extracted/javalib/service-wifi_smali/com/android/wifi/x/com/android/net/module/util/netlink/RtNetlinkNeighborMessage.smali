.class public Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;
.super Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkMessage;
.source "RtNetlinkNeighborMessage.java"


# instance fields
.field private mDestination:Ljava/net/InetAddress;

.field private mLinkLayerAddr:[B

.field private mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

.field private mNumProbes:I


# direct methods
.method static bridge synthetic -$$Nest$fputmDestination(Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;Ljava/net/InetAddress;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mDestination:Ljava/net/InetAddress;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLinkLayerAddr(Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;[B)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mLinkLayerAddr:[B

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNdmsg(Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetRequiredSpace(Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->getRequiredSpace()I

    move-result p0

    return p0
.end method

.method private constructor <init>(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;)V
    .registers 2

    .line 245
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    const/4 p1, 0x0

    .line 246
    iput-object p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

    .line 247
    iput-object p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mDestination:Ljava/net/InetAddress;

    .line 248
    iput-object p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mLinkLayerAddr:[B

    const/4 p1, 0x0

    .line 249
    iput p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNumProbes:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;-><init>(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    return-void
.end method

.method private getRequiredSpace()I
    .registers 3

    .line 275
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mDestination:Ljava/net/InetAddress;

    const/16 v1, 0x1c

    if-eqz v0, :cond_12

    .line 277
    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x4

    .line 276
    invoke-static {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result v0

    add-int/2addr v1, v0

    .line 279
    :cond_12
    iget-object p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mLinkLayerAddr:[B

    if-eqz p0, :cond_1e

    .line 280
    array-length p0, p0

    add-int/lit8 p0, p0, 0x4

    invoke-static {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result p0

    add-int/2addr v1, p0

    :cond_1e
    return v1
.end method

.method private static packNlAttr(S[BLjava/nio/ByteBuffer;)V
    .registers 4

    .line 289
    new-instance v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>()V

    .line 290
    iput-short p0, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    .line 291
    iput-object p1, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    .line 292
    array-length p0, p1

    add-int/lit8 p0, p0, 0x4

    int-to-short p0, p0

    iput-short p0, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    .line 293
    invoke-virtual {v0, p2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    return-void
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 4

    .line 300
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 301
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;->pack(Ljava/nio/ByteBuffer;)V

    .line 303
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mDestination:Ljava/net/InetAddress;

    if-eqz v0, :cond_18

    const/4 v1, 0x1

    .line 304
    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    invoke-static {v1, v0, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->packNlAttr(S[BLjava/nio/ByteBuffer;)V

    .line 306
    :cond_18
    iget-object p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mLinkLayerAddr:[B

    if-eqz p0, :cond_20

    const/4 v0, 0x2

    .line 307
    invoke-static {v0, p0, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->packNlAttr(S[BLjava/nio/ByteBuffer;)V

    :cond_20
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 313
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mDestination:Ljava/net/InetAddress;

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
    iget-object v3, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    if-nez v3, :cond_19

    move-object v3, v1

    goto :goto_23

    :cond_19
    sget v4, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->toString(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v3

    :goto_23
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "}, ndmsg{"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    iget-object v3, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

    if-nez v3, :cond_31

    move-object v3, v1

    goto :goto_35

    :cond_31
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_35
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "}, destination{"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "} linklayeraddr{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mLinkLayerAddr:[B

    .line 319
    invoke-static {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkConstants;->hexify([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "} probes{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->mNumProbes:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "} cacheinfo{"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
