.class Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;
.super Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;
.source "EthernetTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EthernetNetlinkMonitor"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/os/Handler;)V
    .registers 9

    .line 196
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    .line 197
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$sfgetsLog()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v2

    const-class p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    sget v4, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p2

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;-><init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;II)V

    return-void
.end method

.method private onDelLink(Ljava/lang/String;)V
    .registers 5

    .line 211
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onInterfaceRemoved, iface: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$mstopTrackingInterface(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;)V

    return-void
.end method

.method private onNewLink(Ljava/lang/String;Z)V
    .registers 6

    .line 202
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$fgetmFactory(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$fgetmTetheringInterface(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 203
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onInterfaceAdded, iface: "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$mmaybeTrackInterface(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;)V

    .line 206
    :cond_2a
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "interfaceLinkStateChanged, iface: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", up: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$mupdateInterfaceState(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;Z)V

    return-void
.end method

.method private processRtNetlinkLinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;)V
    .registers 11

    .line 216
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->getIfinfoHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;

    move-result-object v0

    .line 218
    iget-short v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;->family:S

    sget v2, Landroid/system/OsConstants;->AF_UNSPEC:I

    if-eq v1, v2, :cond_b

    goto :goto_24

    .line 221
    :cond_b
    iget-wide v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;->flags:J

    sget v3, Landroid/system/OsConstants;->IFF_LOOPBACK:I

    int-to-long v3, v3

    and-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_18

    goto :goto_24

    .line 224
    :cond_18
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    .line 225
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-static {v2, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$misValidEthernetInterface(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_25

    :goto_24
    return-void

    .line 227
    :cond_25
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v2

    iget-short v2, v2, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 v5, 0x10

    if-eq v2, v5, :cond_4d

    const/16 v0, 0x11

    if-eq v2, v0, :cond_49

    .line 238
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown rtnetlink link msg type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 234
    :cond_49
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;->onDelLink(Ljava/lang/String;)V

    return-void

    .line 229
    :cond_4d
    iget-wide v5, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;->flags:J

    const-wide/32 v7, 0x10000

    and-long/2addr v5, v7

    cmp-long p1, v5, v3

    if-eqz p1, :cond_59

    const/4 p1, 0x1

    goto :goto_5a

    :cond_59
    const/4 p1, 0x0

    .line 230
    :goto_5a
    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;->onNewLink(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method protected processNetlinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;J)V
    .registers 4

    .line 246
    instance-of p2, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;

    if-eqz p2, :cond_a

    .line 247
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;->processRtNetlinkLinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;)V

    return-void

    .line 249
    :cond_a
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unknown netlink message: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
