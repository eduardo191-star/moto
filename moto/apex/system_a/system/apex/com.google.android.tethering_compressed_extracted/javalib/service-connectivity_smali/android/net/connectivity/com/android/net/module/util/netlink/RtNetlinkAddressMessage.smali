.class public Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.source "RtNetlinkAddressMessage.java"


# instance fields
.field private mFlags:I

.field private mIfacacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;

.field private mIfaddrmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

.field private mIpAddress:Ljava/net/InetAddress;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V
    .registers 8

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 80
    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;I)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;Ljava/net/InetAddress;Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;I)V
    .registers 6

    .line 72
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 73
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfaddrmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    .line 74
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    .line 75
    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfacacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;

    .line 76
    iput p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mFlags:I

    return-void
.end method

.method private getRequiredSpace(I)I
    .registers 4

    .line 266
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    .line 267
    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x4

    .line 266
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x18

    const/16 v1, 0x14

    .line 269
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x8

    .line 273
    sget v1, Landroid/system/OsConstants;->AF_INET:I

    if-ne p1, v1, :cond_38

    .line 275
    iget-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    .line 276
    invoke-virtual {p1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p1

    array-length p1, p1

    add-int/lit8 p1, p1, 0x4

    .line 275
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result p1

    add-int/2addr v0, p1

    .line 278
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    .line 279
    invoke-virtual {p0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p0

    array-length p0, p0

    add-int/lit8 p0, p0, 0x4

    .line 278
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result p0

    add-int/2addr v0, p0

    :cond_38
    return v0
.end method

.method public static newRtmDelAddressMessage(ILjava/net/InetAddress;SI)[B
    .registers 13

    .line 223
    const-string v0, "IP address to be deleted via netlink message cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 226
    invoke-virtual {p1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x4

    .line 225
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x18

    .line 229
    new-array v1, v0, [B

    .line 230
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 231
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 233
    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-direct {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>()V

    .line 234
    iput v0, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    const/16 v0, 0x15

    .line 235
    iput-short v0, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 v0, 0x5

    .line 236
    iput-short v0, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 237
    iput p0, v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    .line 238
    invoke-virtual {v3, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 241
    instance-of p0, p1, Ljava/net/Inet6Address;

    if-eqz p0, :cond_39

    sget p0, Landroid/system/OsConstants;->AF_INET6:I

    goto :goto_3b

    :cond_39
    sget p0, Landroid/system/OsConstants;->AF_INET:I

    :goto_3b
    int-to-byte p0, p0

    .line 248
    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    int-to-short v4, p0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v5, p2

    move v8, p3

    invoke-direct/range {v3 .. v8}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;-><init>(SSSSI)V

    .line 250
    invoke-virtual {v3, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->pack(Ljava/nio/ByteBuffer;)V

    .line 252
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 p2, 0x1

    invoke-direct {p0, p2, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SLjava/net/InetAddress;)V

    .line 253
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    return-object v1
.end method

.method public static newRtmNewAddressMessage(ILjava/net/InetAddress;SIBIJJ)[B
    .registers 22

    .line 191
    const-string v0, "IP address to be set via netlink message cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 193
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>()V

    const/16 v1, 0x14

    .line 194
    iput-short v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 v1, 0x105

    .line 195
    iput-short v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 196
    iput p0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    .line 198
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 200
    instance-of v1, p1, Ljava/net/Inet6Address;

    if-eqz v1, :cond_20

    sget v1, Landroid/system/OsConstants;->AF_INET6:I

    goto :goto_22

    :cond_20
    sget v1, Landroid/system/OsConstants;->AF_INET:I

    :goto_22
    int-to-byte v1, v1

    .line 203
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    int-to-short v3, v1

    const/4 v5, 0x0

    move/from16 v4, p4

    int-to-short v6, v4

    move v4, p2

    move/from16 v7, p5

    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;-><init>(SSSSI)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfaddrmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    .line 205
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    .line 206
    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    move-wide/from16 v4, p6

    move-wide/from16 v6, p8

    invoke-direct/range {v3 .. v11}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;-><init>(JJJJ)V

    iput-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfacacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;

    .line 208
    iput p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mFlags:I

    .line 210
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->getRequiredSpace(I)I

    move-result p1

    new-array v1, p1, [B

    .line 211
    iput p1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 212
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 213
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 214
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->pack(Ljava/nio/ByteBuffer;)V

    return-object v1
.end method

.method public static parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;
    .registers 5

    .line 112
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 114
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    move-result-object p0

    iput-object p0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfaddrmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    const/4 v1, 0x0

    if-nez p0, :cond_f

    return-object v1

    .line 118
    :cond_f
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    const/4 v2, 0x1

    .line 119
    invoke-static {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v2

    if-nez v2, :cond_1b

    return-object v1

    .line 121
    :cond_1b
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInetAddress()Ljava/net/InetAddress;

    move-result-object v2

    iput-object v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    if-nez v2, :cond_24

    return-object v1

    .line 125
    :cond_24
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v2, 0x6

    .line 126
    invoke-static {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v2

    if-eqz v2, :cond_38

    .line 128
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;

    move-result-object v2

    iput-object v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfacacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;

    .line 132
    :cond_38
    iget-object v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfaddrmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    iget-short v2, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->flags:S

    iput v2, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mFlags:I

    .line 135
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 p0, 0x8

    .line 136
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-nez p0, :cond_4a

    return-object v1

    .line 138
    :cond_4a
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object p0

    if-nez p0, :cond_51

    return-object v1

    .line 140
    :cond_51
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    iput p0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mFlags:I

    return-object v0
.end method


# virtual methods
.method public getFlags()I
    .registers 1

    .line 84
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mFlags:I

    return p0
.end method

.method public getIfaddrHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;
    .registers 1

    .line 89
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfaddrmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    return-object p0
.end method

.method public getIpAddress()Ljava/net/InetAddress;
    .registers 1

    .line 94
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    return-object p0
.end method

.method protected pack(Ljava/nio/ByteBuffer;)V
    .registers 5

    .line 150
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 151
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfaddrmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->pack(Ljava/nio/ByteBuffer;)V

    .line 153
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v1, 0x1

    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SLjava/net/InetAddress;)V

    .line 154
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 156
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfacacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;

    if-eqz v0, :cond_28

    .line 157
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x6

    .line 158
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[B)V

    .line 159
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 164
    :cond_28
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v1, 0x8

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mFlags:I

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    .line 165
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 175
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    instance-of v1, v0, Ljava/net/Inet4Address;

    if-eqz v1, :cond_58

    .line 176
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x2

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SLjava/net/InetAddress;)V

    .line 177
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 179
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    check-cast v0, Ljava/net/Inet4Address;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfaddrmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    iget-short p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->prefixLen:S

    .line 180
    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/Inet4AddressUtils;->getBroadcastAddress(Ljava/net/Inet4Address;I)Ljava/net/Inet4Address;

    move-result-object p0

    .line 181
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SLjava/net/InetAddress;)V

    .line 182
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    :cond_58
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 286
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RtNetlinkAddressMessage{ nlmsghdr{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    sget v2, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    .line 287
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, Ifaddrmsg{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfaddrmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    .line 288
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, IP Address{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIpAddress:Ljava/net/InetAddress;

    .line 289
    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, IfacacheInfo{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mIfacacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;

    if-nez v1, :cond_3e

    const-string v1, ""

    goto :goto_42

    :cond_3e
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_42
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, Address Flags{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->mFlags:I

    .line 291
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
