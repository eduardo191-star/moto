.class Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;
.super Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;
.source "EthernetTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EthernetNetlinkMonitor"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/os/Handler;)V
    .registers 9

    .line 220
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    .line 221
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$sfgetsLog()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v2

    const-class p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    sget v4, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p2

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;-><init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;II)V

    return-void
.end method

.method private isInterfaceTracked(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)Z
    .registers 4

    .line 249
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    .line 250
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$fgetmFactory(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    return v1

    .line 251
    :cond_12
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$fgetmTetheringInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    move-result-object v0

    if-eqz v0, :cond_27

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$fgetmTetheringInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_27

    return v1

    :cond_27
    const/4 p0, 0x0

    return p0
.end method

.method private onDelLink(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V
    .registers 5

    .line 269
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->isInterfaceTracked(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 270
    :cond_7
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onInterfaceRemoved: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$mstopTrackingInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V

    return-void
.end method

.method private onNewLink(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Z)V
    .registers 7

    .line 256
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->isInterfaceTracked(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)Z

    move-result v0

    if-nez v0, :cond_39

    .line 257
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 258
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$minferTrackingReason(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;)Ljava/util/EnumSet;

    move-result-object v0

    .line 259
    invoke-virtual {v0}, Ljava/util/EnumSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    return-void

    .line 261
    :cond_17
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onInterfaceAdded: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " for reason: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-static {v1, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$mtrackInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Ljava/util/EnumSet;)V

    .line 264
    :cond_39
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "interfaceLinkStateChanged: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", up: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$mupdateInterfaceState(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Z)V

    return-void
.end method

.method private processRtNetlinkLinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;)V
    .registers 10

    .line 275
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->getIfinfoHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;

    move-result-object v0

    .line 277
    iget-short v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;->family:S

    sget v2, Landroid/system/OsConstants;->AF_UNSPEC:I

    if-eq v1, v2, :cond_b

    goto :goto_65

    .line 280
    :cond_b
    iget-wide v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;->flags:J

    sget v3, Landroid/system/OsConstants;->IFF_LOOPBACK:I

    int-to-long v3, v3

    and-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_18

    goto :goto_65

    .line 284
    :cond_18
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->getHardwareAddress()Landroid/net/MacAddress;

    move-result-object v1

    if-nez v1, :cond_1f

    goto :goto_65

    .line 291
    :cond_1f
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    .line 292
    new-instance v5, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    iget v6, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;->index:I

    invoke-direct {v5, v2, v1, v6}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;-><init>(Ljava/lang/String;Landroid/net/MacAddress;I)V

    .line 294
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v1

    iget-short v1, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 v2, 0x3

    if-eq v1, v2, :cond_65

    const/16 v2, 0x10

    if-eq v1, v2, :cond_55

    const/16 v0, 0x11

    if-eq v1, v0, :cond_51

    .line 306
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown rtnetlink link msg type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 300
    :cond_51
    invoke-direct {p0, v5}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->onDelLink(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V

    return-void

    .line 296
    :cond_55
    iget-wide v0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;->flags:J

    const-wide/32 v6, 0x10000

    and-long/2addr v0, v6

    cmp-long p1, v0, v3

    if-eqz p1, :cond_61

    const/4 p1, 0x1

    goto :goto_62

    :cond_61
    const/4 p1, 0x0

    .line 297
    :goto_62
    invoke-direct {p0, v5, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->onNewLink(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Z)V

    :cond_65
    :goto_65
    return-void
.end method


# virtual methods
.method protected processNetlinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;J)V
    .registers 4

    .line 314
    instance-of p2, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;

    if-eqz p2, :cond_a

    .line 315
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->processRtNetlinkLinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;)V

    return-void

    .line 317
    :cond_a
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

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

.method public requestLinkDump()V
    .registers 4

    const/16 v0, 0x11

    .line 230
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 231
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 233
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>()V

    .line 234
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    iput v2, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    const/16 v2, 0x12

    .line 235
    iput-short v2, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 v2, 0x301

    .line 236
    iput-short v2, v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 237
    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 242
    sget v1, Landroid/system/OsConstants;->AF_UNSPEC:I

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 243
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 245
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;->sendNetlinkMessage(Ljava/nio/ByteBuffer;)V

    return-void
.end method
