.class public Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.super Ljava/lang/Object;
.source "NetlinkMessage.java"


# instance fields
.field protected final mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V
    .registers 2

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    return-void
.end method

.method protected static newNlMsgByteBuffer(I)Ljava/nio/ByteBuffer;
    .registers 2

    add-int/lit8 p0, p0, 0x10

    .line 191
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 192
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;I)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
    .registers 9

    if-eqz p0, :cond_7

    .line 53
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    goto :goto_8

    :cond_7
    const/4 v0, -0x1

    .line 54
    :goto_8
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    return-object v2

    .line 59
    :cond_10
    iget v3, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result v3

    add-int/lit8 v4, v3, -0x10

    if-ltz v4, :cond_53

    .line 61
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    if-le v4, v5, :cond_21

    goto :goto_53

    .line 69
    :cond_21
    iget-short v5, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 v6, 0xf

    if-gt v5, v6, :cond_2c

    .line 70
    invoke-static {v1, p0, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->parseCtlMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;I)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object p0

    return-object p0

    .line 77
    :cond_2c
    sget v4, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    if-ne p1, v4, :cond_35

    .line 78
    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->parseRtMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object v2

    goto :goto_4e

    .line 79
    :cond_35
    sget v4, Landroid/system/OsConstants;->NETLINK_INET_DIAG:I

    if-ne p1, v4, :cond_3e

    .line 80
    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->parseInetDiagMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object v2

    goto :goto_4e

    .line 81
    :cond_3e
    sget v4, Landroid/system/OsConstants;->NETLINK_NETFILTER:I

    if-ne p1, v4, :cond_47

    .line 82
    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->parseNfMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object v2

    goto :goto_4e

    :cond_47
    const/4 v4, 0x6

    if-ne p1, v4, :cond_4e

    .line 84
    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->parseXfrmMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object v2

    :cond_4e
    :goto_4e
    add-int/2addr v0, v3

    .line 91
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v2

    .line 63
    :cond_53
    :goto_53
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v2
.end method

.method private static parseCtlMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;I)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
    .registers 5

    .line 121
    iget-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 v1, 0x2

    if-eq v0, v1, :cond_13

    .line 127
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 128
    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    return-object p1

    .line 123
    :cond_13
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;

    move-result-object p0

    return-object p0
.end method

.method private static parseInetDiagMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
    .registers 4

    .line 162
    iget-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 v1, 0x14

    if-eq v0, v1, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 164
    :cond_8
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    move-result-object p0

    return-object p0
.end method

.method private static parseNfMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
    .registers 4

    .line 172
    iget-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 v1, 0x100

    if-eq v0, v1, :cond_c

    const/16 v1, 0x102

    if-eq v0, v1, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 177
    :cond_c
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;

    move-result-object p0

    return-object p0
.end method

.method private static parseRtMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
    .registers 4

    .line 136
    iget-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 v1, 0x10

    if-eq v0, v1, :cond_3b

    const/16 v1, 0x11

    if-eq v0, v1, :cond_3b

    const/16 v1, 0x14

    if-eq v0, v1, :cond_36

    const/16 v1, 0x15

    if-eq v0, v1, :cond_36

    const/16 v1, 0x34

    if-eq v0, v1, :cond_31

    const/16 v1, 0x44

    if-eq v0, v1, :cond_2c

    packed-switch v0, :pswitch_data_40

    packed-switch v0, :pswitch_data_4a

    const/4 p0, 0x0

    return-object p0

    .line 150
    :pswitch_22
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;->parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkNeighborMessage;

    move-result-object p0

    return-object p0

    .line 146
    :pswitch_27
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;

    move-result-object p0

    return-object p0

    .line 152
    :cond_2c
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;->parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NduseroptMessage;

    move-result-object p0

    return-object p0

    .line 154
    :cond_31
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;

    move-result-object p0

    return-object p0

    .line 142
    :cond_36
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;

    move-result-object p0

    return-object p0

    .line 139
    :cond_3b
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;

    move-result-object p0

    return-object p0

    :pswitch_data_40
    .packed-switch 0x18
        :pswitch_27
        :pswitch_27
        :pswitch_27
    .end packed-switch

    :pswitch_data_4a
    .packed-switch 0x1c
        :pswitch_22
        :pswitch_22
        :pswitch_22
    .end packed-switch
.end method

.method private static parseXfrmMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
    .registers 2

    .line 185
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;->parseXfrmInternal(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;
    .registers 1

    .line 105
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetlinkMessage{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
