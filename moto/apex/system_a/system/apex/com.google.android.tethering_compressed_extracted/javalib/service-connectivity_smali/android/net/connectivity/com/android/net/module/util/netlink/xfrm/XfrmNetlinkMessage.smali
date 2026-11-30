.class public abstract Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.source "XfrmNetlinkMessage.java"


# static fields
.field public static final XFRM_INF:Ljava/math/BigInteger;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 50
    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "FFFFFFFFFFFFFFFF"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;->XFRM_INF:Ljava/math/BigInteger;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V
    .registers 2

    .line 53
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    return-void
.end method

.method public static parseXfrmInternal(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;
    .registers 4

    .line 69
    iget-short v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 v1, 0x10

    if-eq v0, v1, :cond_11

    const/16 v1, 0x12

    if-eq v0, v1, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 73
    :cond_c
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;->parseInternal(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;

    move-result-object p0

    return-object p0

    .line 71
    :cond_11
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->parseInternal(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 83
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 84
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;->packPayload(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method protected abstract packPayload(Ljava/nio/ByteBuffer;)V
.end method
