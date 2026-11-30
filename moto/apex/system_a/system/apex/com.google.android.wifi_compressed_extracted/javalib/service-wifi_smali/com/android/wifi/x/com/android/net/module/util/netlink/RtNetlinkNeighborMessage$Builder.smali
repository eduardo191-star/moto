.class public Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;
.super Ljava/lang/Object;
.source "RtNetlinkNeighborMessage.java"


# instance fields
.field private mDestination:Ljava/net/InetAddress;

.field private final mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

.field private mLinkLayerAddr:[B

.field private final mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    new-instance v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    .line 154
    new-instance v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;
    .registers 4

    .line 162
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget-short v1, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    if-eqz v1, :cond_26

    .line 165
    new-instance v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;-><init>(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage-IA;)V

    .line 166
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->-$$Nest$fputmNdmsg(Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;)V

    .line 167
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mDestination:Ljava/net/InetAddress;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->-$$Nest$fputmDestination(Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;Ljava/net/InetAddress;)V

    .line 168
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mLinkLayerAddr:[B

    if-eqz v0, :cond_1d

    .line 169
    invoke-static {v1, v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->-$$Nest$fputmLinkLayerAddr(Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;[B)V

    .line 171
    :cond_1d
    iget-object p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-static {v1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->-$$Nest$mgetRequiredSpace(Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    return-object v1

    .line 163
    :cond_26
    const-string p0, "Netlink message type is not set"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setDestination(Ljava/net/InetAddress;)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;
    .registers 3

    .line 221
    iput-object p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mDestination:Ljava/net/InetAddress;

    .line 225
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

    if-nez p1, :cond_c

    .line 223
    sget p1, Landroid/system/OsConstants;->AF_UNSPEC:I

    int-to-byte p1, p1

    iput-byte p1, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;->ndm_family:B

    return-object p0

    .line 225
    :cond_c
    instance-of p1, p1, Ljava/net/Inet6Address;

    if-eqz p1, :cond_13

    .line 226
    sget p1, Landroid/system/OsConstants;->AF_INET6:I

    goto :goto_15

    :cond_13
    sget p1, Landroid/system/OsConstants;->AF_INET:I

    :goto_15
    int-to-byte p1, p1

    iput-byte p1, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;->ndm_family:B

    return-object p0
.end method

.method public setIfIndex(I)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;
    .registers 3

    if-ltz p1, :cond_7

    .line 206
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

    iput p1, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;->ndm_ifindex:I

    return-object p0

    .line 204
    :cond_7
    const-string p0, "Negative interface index: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setLinkLayerAddress([B)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;
    .registers 2

    .line 233
    iput-object p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mLinkLayerAddr:[B

    return-object p0
.end method

.method public setNlMsgFlags(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;
    .registers 3

    .line 188
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iput-short p1, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    return-object p0
.end method

.method public setNlMsgSeq(I)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;
    .registers 3

    if-ltz p1, :cond_7

    .line 197
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iput p1, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    return-object p0

    .line 195
    :cond_7
    const-string p0, "Negative sequence number: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setNlMsgType(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;
    .registers 3

    const/16 v0, 0x1c

    if-eq p1, v0, :cond_14

    const/16 v0, 0x1e

    if-eq p1, v0, :cond_14

    const/16 v0, 0x1d

    if-ne p1, v0, :cond_d

    goto :goto_14

    .line 180
    :cond_d
    const-string p0, "Unsupported netlink message type: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 182
    :cond_14
    :goto_14
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iput-short p1, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    return-object p0
.end method

.method public setState(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;
    .registers 3

    .line 212
    invoke-static {p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;->isNudStateValid(S)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 215
    iget-object v0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/RtNetlinkNeighborMessage$Builder;->mNdmsg:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;

    iput-short p1, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNdMsg;->ndm_state:S

    return-object p0

    .line 213
    :cond_b
    const-string p0, "Invalid NUD state: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method
