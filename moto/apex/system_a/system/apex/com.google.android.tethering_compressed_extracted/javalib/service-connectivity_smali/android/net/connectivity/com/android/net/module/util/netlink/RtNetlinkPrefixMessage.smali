.class public Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.source "RtNetlinkPrefixMessage.java"


# instance fields
.field private mPreferredLifetime:J

.field private mPrefix:Landroid/net/IpPrefix;

.field private mPrefixmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;

.field private mValidLifetime:J


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V
    .registers 10

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 65
    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;Landroid/net/IpPrefix;JJ)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;Landroid/net/IpPrefix;JJ)V
    .registers 8

    .line 57
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 58
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPrefixmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;

    .line 59
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPrefix:Landroid/net/IpPrefix;

    .line 60
    iput-wide p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPreferredLifetime:J

    .line 61
    iput-wide p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mValidLifetime:J

    return-void
.end method

.method public static parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;
    .registers 7

    const/4 v0, 0x0

    .line 102
    :try_start_1
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 103
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;

    move-result-object p0

    iput-object p0, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPrefixmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;

    .line 106
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    const/4 v2, 0x1

    .line 107
    invoke-static {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v2

    if-nez v2, :cond_18

    return-object v0

    .line 109
    :cond_18
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInetAddress()Ljava/net/InetAddress;

    move-result-object v2

    check-cast v2, Ljava/net/Inet6Address;

    if-nez v2, :cond_21

    return-object v0

    .line 111
    :cond_21
    new-instance v3, Landroid/net/IpPrefix;

    iget-object v4, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPrefixmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;

    iget-short v4, v4, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;->prefix_len:S

    invoke-direct {v3, v2, v4}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    iput-object v3, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPrefix:Landroid/net/IpPrefix;

    .line 114
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 p0, 0x2

    .line 115
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-nez p0, :cond_37

    return-object v0

    .line 117
    :cond_37
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    if-nez p0, :cond_3e

    return-object v0

    .line 119
    :cond_3e
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;

    move-result-object p0

    .line 120
    iget-wide v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;->preferred_time:J

    iput-wide v2, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPreferredLifetime:J

    .line 121
    iget-wide p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;->valid_time:J

    iput-wide p0, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mValidLifetime:J
    :try_end_4a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_4a} :catch_4b

    return-object v1

    :catch_4b
    return-object v0
.end method


# virtual methods
.method protected pack(Ljava/nio/ByteBuffer;)V
    .registers 7

    .line 134
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 135
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPrefixmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;->pack(Ljava/nio/ByteBuffer;)V

    .line 138
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPrefix:Landroid/net/IpPrefix;

    .line 139
    invoke-virtual {v1}, Landroid/net/IpPrefix;->getRawAddress()[B

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[B)V

    .line 140
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 143
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPreferredLifetime:J

    iget-wide v3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mValidLifetime:J

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;-><init>(JJ)V

    .line 145
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v1, 0x2

    .line 146
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v0

    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[B)V

    .line 147
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RtNetlinkPrefixMessage{ nlmsghdr{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    sget v2, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    .line 153
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, prefixmsg{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPrefixmsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;

    .line 154
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, IP Prefix{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPrefix:Landroid/net/IpPrefix;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}, preferred lifetime{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mPreferredLifetime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "}, valid lifetime{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkPrefixMessage;->mValidLifetime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
