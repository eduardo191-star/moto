.class public Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.source "NetlinkErrorMessage.java"


# instance fields
.field private mNlMsgErr:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V
    .registers 2

    .line 54
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    const/4 p1, 0x0

    .line 55
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->mNlMsgErr:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;

    return-void
.end method

.method public static parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;
    .registers 3

    .line 41
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 43
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;

    move-result-object p0

    iput-object p0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->mNlMsgErr:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;

    if-nez p0, :cond_f

    const/4 p0, 0x0

    return-object p0

    :cond_f
    return-object v0
.end method


# virtual methods
.method public getNlMsgError()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;
    .registers 1

    .line 59
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->mNlMsgErr:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetlinkErrorMessage{ nlmsghdr{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    const-string v2, ""

    if-nez v1, :cond_f

    move-object v1, v2

    goto :goto_13

    :cond_f
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, nlmsgerr{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->mNlMsgErr:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;

    if-nez p0, :cond_20

    goto :goto_24

    :cond_20
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_24
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
