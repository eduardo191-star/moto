.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/SocketNetlinkMonitor;
.super Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;
.source "SocketNetlinkMonitor.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;


# static fields
.field public static final TAG:Ljava/lang/String; = "SocketNetlinkMonitor"


# instance fields
.field private final mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;

.field private final mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;)V
    .registers 10

    .line 47
    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/SocketNetlinkMonitor;->TAG:Ljava/lang/String;

    sget v4, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    const/16 v5, 0x110

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;-><init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;II)V

    .line 49
    iput-object p3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/SocketNetlinkMonitor;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;

    .line 50
    iput-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/SocketNetlinkMonitor;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-void
.end method

.method private processRtNetlinkAddressMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;)V
    .registers 8

    .line 63
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->getIfaddrHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    move-result-object v0

    .line 64
    new-instance v1, Landroid/net/LinkAddress;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->getIpAddress()Ljava/net/InetAddress;

    move-result-object v2

    iget-short v3, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->prefixLen:S

    .line 65
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;->getFlags()I

    move-result v4

    iget-short v5, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->scope:S

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;III)V

    .line 66
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v2

    iget-short v2, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 v3, 0x14

    if-eq v2, v3, :cond_45

    const/16 v3, 0x15

    if-eq v2, v3, :cond_3d

    .line 76
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/SocketNetlinkMonitor;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown rtnetlink address msg type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object p1

    iget-short p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void

    .line 73
    :cond_3d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/SocketNetlinkMonitor;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;

    iget p1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->index:I

    invoke-interface {p0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;->deleteInterfaceAddress(ILandroid/net/LinkAddress;)V

    return-void

    .line 68
    :cond_45
    invoke-virtual {v1}, Landroid/net/LinkAddress;->isPreferred()Z

    move-result p1

    if-eqz p1, :cond_52

    .line 69
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/SocketNetlinkMonitor;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;

    iget p1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->index:I

    invoke-interface {p0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;->addOrUpdateInterfaceAddress(ILandroid/net/LinkAddress;)V

    :cond_52
    return-void
.end method


# virtual methods
.method public isSupported()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public processNetlinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;J)V
    .registers 4

    .line 54
    instance-of p2, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;

    if-eqz p2, :cond_9

    .line 55
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/SocketNetlinkMonitor;->processRtNetlinkAddressMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkAddressMessage;)V

    :cond_9
    return-void
.end method

.method public startMonitoring()V
    .registers 1

    .line 87
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->start()Z

    return-void
.end method
