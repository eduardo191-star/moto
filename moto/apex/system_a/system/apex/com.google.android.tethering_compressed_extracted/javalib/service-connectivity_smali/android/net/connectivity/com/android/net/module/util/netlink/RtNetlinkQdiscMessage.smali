.class public abstract Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkQdiscMessage;
.super Ljava/lang/Object;
.source "RtNetlinkQdiscMessage.java"


# direct methods
.method private static createRtmQdiscMessage(ILjava/lang/String;Z)[B
    .registers 14

    .line 47
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SLjava/lang/String;)V

    .line 50
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getAlignedLength()I

    move-result p1

    const/16 v1, 0x24

    add-int/2addr p1, v1

    .line 52
    new-array v2, p1, [B

    .line 53
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 54
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 56
    new-instance v4, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-direct {v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>()V

    if-eqz p2, :cond_28

    .line 58
    iput-short v1, v4, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 p2, 0x605

    .line 59
    iput-short p2, v4, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    goto :goto_2f

    :cond_28
    const/16 p2, 0x25

    .line 61
    iput-short p2, v4, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 p2, 0x5

    .line 62
    iput-short p2, v4, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 64
    :goto_2f
    iput p1, v4, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 65
    invoke-virtual {v4, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 67
    new-instance v5, Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;

    sget p1, Landroid/system/OsConstants;->AF_UNSPEC:I

    int-to-short v6, p1

    const/16 p1, -0xf

    const/4 p2, 0x0

    .line 68
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkQdiscMessage;->tcHMake(II)I

    move-result v8

    const/16 v9, -0xf

    const/4 v10, 0x0

    move v7, p0

    invoke-direct/range {v5 .. v10}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;-><init>(SIIII)V

    .line 69
    invoke-virtual {v5, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;->pack(Ljava/nio/ByteBuffer;)V

    .line 70
    invoke-virtual {v0, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    return-object v2
.end method

.method public static newRtmDelQdiscMessage(ILjava/lang/String;)[B
    .registers 3

    const/4 v0, 0x0

    .line 85
    invoke-static {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkQdiscMessage;->createRtmQdiscMessage(ILjava/lang/String;Z)[B

    move-result-object p0

    return-object p0
.end method

.method public static newRtmNewQdiscMessage(ILjava/lang/String;)[B
    .registers 3

    const/4 v0, 0x1

    .line 78
    invoke-static {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkQdiscMessage;->createRtmQdiscMessage(ILjava/lang/String;Z)[B

    move-result-object p0

    return-object p0
.end method

.method private static tcHMake(II)I
    .registers 3

    .line 0
    const/high16 v0, -0x10000

    and-int/2addr p0, v0

    const v0, 0xffff

    and-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method
