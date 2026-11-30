.class public Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.source "RtNetlinkRouteMessage.java"


# instance fields
.field private mDestination:Landroid/net/IpPrefix;

.field private mGateway:Ljava/net/InetAddress;

.field private mIifIndex:I

.field private mIsResolved:Z

.field private mOifIndex:I

.field private mRtaCacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;

.field private mRtmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

.field private mSinceLastUseMillis:J

.field private mSource:Landroid/net/IpPrefix;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;)V
    .registers 12

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 101
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;Landroid/net/IpPrefix;Landroid/net/IpPrefix;Ljava/net/InetAddress;IILandroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;Landroid/net/IpPrefix;Landroid/net/IpPrefix;Ljava/net/InetAddress;IILandroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;)V
    .registers 9

    .line 89
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 90
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    .line 91
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSource:Landroid/net/IpPrefix;

    .line 92
    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mDestination:Landroid/net/IpPrefix;

    .line 93
    iput-object p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mGateway:Ljava/net/InetAddress;

    .line 94
    iput p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mIifIndex:I

    .line 95
    iput p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mOifIndex:I

    .line 96
    iput-object p8, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtaCacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;

    const-wide/16 p1, -0x1

    .line 97
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSinceLastUseMillis:J

    return-void
.end method

.method private static matchRouteAddressFamily(Ljava/net/InetAddress;I)Z
    .registers 3

    .line 178
    instance-of v0, p0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_8

    sget v0, Landroid/system/OsConstants;->AF_INET:I

    if-eq p1, v0, :cond_14

    :cond_8
    instance-of p0, p0, Ljava/net/Inet6Address;

    if-eqz p0, :cond_16

    sget p0, Landroid/system/OsConstants;->AF_INET6:I

    if-eq p1, p0, :cond_14

    const/16 p0, 0x81

    if-ne p1, p0, :cond_16

    :cond_14
    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;
    .registers 9

    .line 194
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 196
    :cond_8
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;

    invoke-direct {v2, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;)V

    .line 197
    iget-object p0, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    iget-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->family:S

    .line 198
    iget-wide v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->flags:J

    const-wide/16 v5, 0x20

    and-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long p0, v3, v5

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez p0, :cond_20

    move p0, v3

    goto :goto_21

    :cond_20
    move p0, v4

    :goto_21
    iput-boolean p0, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mIsResolved:Z

    .line 201
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    .line 202
    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v3

    if-eqz v3, :cond_47

    .line 204
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInetAddress()Ljava/net/InetAddress;

    move-result-object v3

    if-nez v3, :cond_34

    return-object v1

    .line 208
    :cond_34
    invoke-static {v3, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->matchRouteAddressFamily(Ljava/net/InetAddress;I)Z

    move-result v5

    if-nez v5, :cond_3b

    return-object v1

    .line 209
    :cond_3b
    new-instance v5, Landroid/net/IpPrefix;

    iget-object v6, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    iget-short v6, v6, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->dstLen:S

    invoke-direct {v5, v3, v6}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    iput-object v5, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mDestination:Landroid/net/IpPrefix;

    goto :goto_68

    .line 210
    :cond_47
    sget v3, Landroid/system/OsConstants;->AF_INET:I

    if-ne v0, v3, :cond_55

    .line 211
    new-instance v3, Landroid/net/IpPrefix;

    sget-object v5, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV4_ADDR_ANY:Ljava/net/Inet4Address;

    invoke-direct {v3, v5, v4}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    iput-object v3, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mDestination:Landroid/net/IpPrefix;

    goto :goto_68

    .line 212
    :cond_55
    sget v3, Landroid/system/OsConstants;->AF_INET6:I

    if-eq v0, v3, :cond_5f

    const/16 v3, 0x81

    if-ne v0, v3, :cond_5e

    goto :goto_5f

    :cond_5e
    return-object v1

    .line 213
    :cond_5f
    :goto_5f
    new-instance v3, Landroid/net/IpPrefix;

    sget-object v5, Landroid/net/connectivity/com/android/net/module/util/NetworkStackConstants;->IPV6_ADDR_ANY:Ljava/net/Inet6Address;

    invoke-direct {v3, v5, v4}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    iput-object v3, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mDestination:Landroid/net/IpPrefix;

    .line 219
    :goto_68
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x2

    .line 220
    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v3

    if-eqz v3, :cond_8b

    .line 222
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInetAddress()Ljava/net/InetAddress;

    move-result-object v3

    if-nez v3, :cond_79

    return-object v1

    .line 226
    :cond_79
    invoke-static {v3, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->matchRouteAddressFamily(Ljava/net/InetAddress;I)Z

    move-result v5

    if-nez v5, :cond_80

    return-object v1

    .line 227
    :cond_80
    new-instance v5, Landroid/net/IpPrefix;

    iget-object v6, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    iget-short v6, v6, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->srcLen:S

    invoke-direct {v5, v3, v6}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    iput-object v5, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSource:Landroid/net/IpPrefix;

    .line 231
    :cond_8b
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x5

    .line 232
    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v3

    if-eqz v3, :cond_a5

    .line 234
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInetAddress()Ljava/net/InetAddress;

    move-result-object v3

    iput-object v3, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mGateway:Ljava/net/InetAddress;

    if-nez v3, :cond_9e

    return-object v1

    .line 238
    :cond_9e
    invoke-static {v3, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->matchRouteAddressFamily(Ljava/net/InetAddress;I)Z

    move-result v0

    if-nez v0, :cond_a5

    return-object v1

    .line 242
    :cond_a5
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v0, 0x3

    .line 243
    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v0

    if-eqz v0, :cond_bc

    .line 245
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_b6

    return-object v1

    .line 249
    :cond_b6
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mIifIndex:I

    .line 253
    :cond_bc
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v0, 0x4

    .line 254
    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v0

    if-eqz v0, :cond_cc

    .line 260
    invoke-virtual {v0, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInt(I)I

    move-result v0

    iput v0, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mOifIndex:I

    .line 264
    :cond_cc
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 v0, 0xc

    .line 265
    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v0

    if-eqz v0, :cond_e1

    .line 267
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;

    move-result-object v0

    iput-object v0, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtaCacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;

    .line 271
    :cond_e1
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 p0, 0x17

    .line 272
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-eqz p0, :cond_fc

    .line 274
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsLong()Ljava/lang/Long;

    move-result-object p0

    if-nez p0, :cond_f3

    return-object v1

    .line 278
    :cond_f3
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    const-wide/16 v0, 0xa

    mul-long/2addr p0, v0

    iput-wide p0, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSinceLastUseMillis:J

    :cond_fc
    return-object v2
.end method


# virtual methods
.method public getDestination()Landroid/net/IpPrefix;
    .registers 1

    .line 135
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mDestination:Landroid/net/IpPrefix;

    return-object p0
.end method

.method public getIifIndex()I
    .registers 1

    .line 121
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mIifIndex:I

    return p0
.end method

.method public getRtmFamily()S
    .registers 1

    .line 109
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    iget-short p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->family:S

    return p0
.end method

.method public getSinceLastUseMillis()J
    .registers 3

    .line 165
    iget-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSinceLastUseMillis:J

    return-wide v0
.end method

.method public getSource()Landroid/net/IpPrefix;
    .registers 1

    .line 143
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSource:Landroid/net/IpPrefix;

    return-object p0
.end method

.method public isResolved()Z
    .registers 1

    .line 117
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mIsResolved:Z

    return p0
.end method

.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 6

    .line 288
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 289
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->pack(Ljava/nio/ByteBuffer;)V

    .line 291
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSource:Landroid/net/IpPrefix;

    if-eqz v0, :cond_1d

    .line 292
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x2

    invoke-virtual {v0}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SLjava/net/InetAddress;)V

    .line 293
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 296
    :cond_1d
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mDestination:Landroid/net/IpPrefix;

    if-eqz v0, :cond_2e

    .line 297
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x1

    invoke-virtual {v0}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SLjava/net/InetAddress;)V

    .line 298
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 301
    :cond_2e
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mGateway:Ljava/net/InetAddress;

    if-eqz v0, :cond_3f

    .line 302
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x5

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[B)V

    .line 303
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 305
    :cond_3f
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mIifIndex:I

    if-eqz v0, :cond_4c

    .line 306
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x3

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    .line 307
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 309
    :cond_4c
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mOifIndex:I

    if-eqz v0, :cond_59

    .line 310
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x4

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    .line 311
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 313
    :cond_59
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtaCacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;

    if-eqz v0, :cond_6b

    .line 314
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v2, 0xc

    .line 315
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[B)V

    .line 316
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 318
    :cond_6b
    iget-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSinceLastUseMillis:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-ltz p0, :cond_80

    const-wide/16 v2, 0xa

    .line 319
    div-long/2addr v0, v2

    .line 320
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v2, 0x17

    invoke-direct {p0, v2, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SJ)V

    .line 321
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    :cond_80
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RtNetlinkRouteMessage{ nlmsghdr{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    sget v2, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    .line 328
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, Rtmsg{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    .line 329
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSource:Landroid/net/IpPrefix;

    const-string v3, ""

    if-nez v2, :cond_31

    move-object v2, v3

    goto :goto_4c

    :cond_31
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "source{"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSource:Landroid/net/IpPrefix;

    invoke-virtual {v4}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_4c
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mDestination:Landroid/net/IpPrefix;

    if-nez v2, :cond_55

    move-object v2, v3

    goto :goto_70

    .line 332
    :cond_55
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "destination{"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mDestination:Landroid/net/IpPrefix;

    invoke-virtual {v4}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_70
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "gateway{"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mGateway:Ljava/net/InetAddress;

    if-nez v2, :cond_7e

    move-object v2, v3

    goto :goto_82

    :cond_7e
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    :goto_82
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mIifIndex:I

    if-nez v2, :cond_8e

    move-object v1, v3

    goto :goto_a1

    :cond_8e
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "iifindex{"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mIifIndex:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_a1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "oifindex{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mOifIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, rta_cacheinfo{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mRtaCacheInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;

    if-nez v1, :cond_b9

    move-object v1, v3

    goto :goto_bd

    :cond_b9
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_bd
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "} "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 337
    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSinceLastUseMillis:J

    const-wide/16 v4, 0x0

    cmp-long v1, v1, v4

    const-string v2, "}"

    if-gez v1, :cond_d0

    goto :goto_e3

    :cond_d0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "sinceLastUseMillis{"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkRouteMessage;->mSinceLastUseMillis:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_e3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
