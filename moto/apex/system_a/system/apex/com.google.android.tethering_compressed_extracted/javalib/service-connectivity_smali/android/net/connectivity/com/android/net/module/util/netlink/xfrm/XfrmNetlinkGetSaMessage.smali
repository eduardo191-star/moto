.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;
.source "XfrmNetlinkGetSaMessage.java"


# instance fields
.field private final mXfrmUsersaId:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;)V
    .registers 3

    .line 53
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 54
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;->mXfrmUsersaId:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/net/InetAddress;JS)V
    .registers 12

    .line 62
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 65
    instance-of p1, p2, Ljava/net/Inet4Address;

    if-eqz p1, :cond_b

    sget p1, Landroid/system/OsConstants;->AF_INET:I

    :goto_9
    move v4, p1

    goto :goto_e

    :cond_b
    sget p1, Landroid/system/OsConstants;->AF_INET6:I

    goto :goto_9

    .line 66
    :goto_e
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;

    move-object v1, p2

    move-wide v2, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;-><init>(Ljava/net/InetAddress;JIS)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;->mXfrmUsersaId:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;

    return-void
.end method

.method public static newXfrmNetlinkGetSaMessage(Ljava/net/InetAddress;JS)[B
    .registers 11

    .line 102
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    const/4 v0, 0x1

    const/4 v2, 0x0

    const/16 v6, 0x18

    const/16 v3, 0x12

    invoke-direct {v1, v6, v3, v0, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>(ISSI)V

    .line 104
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;

    move-object v2, p0

    move-wide v3, p1

    move v5, p3

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/net/InetAddress;JS)V

    .line 107
    invoke-static {v6}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->newNlMsgByteBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 108
    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;->pack(Ljava/nio/ByteBuffer;)V

    .line 110
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method static parseInternal(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;
    .registers 3

    .line 87
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;

    if-nez p1, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 94
    :cond_c
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;)V

    return-object v0
.end method


# virtual methods
.method protected packPayload(Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 71
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;->mXfrmUsersaId:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaId;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method
