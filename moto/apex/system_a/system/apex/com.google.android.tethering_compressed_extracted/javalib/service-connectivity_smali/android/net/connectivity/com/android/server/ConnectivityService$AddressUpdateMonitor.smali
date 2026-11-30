.class public Landroid/net/connectivity/com/android/server/ConnectivityService$AddressUpdateMonitor;
.super Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AddressUpdateMonitor"
.end annotation


# instance fields
.field private final mNetlinkMessageConsumer:Ljava/util/function/Consumer;


# direct methods
.method constructor <init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;Ljava/util/function/Consumer;)V
    .registers 11

    .line 1563
    sget v4, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    const/16 v5, 0x110

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;-><init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;II)V

    .line 1566
    iput-object p4, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$AddressUpdateMonitor;->mNetlinkMessageConsumer:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method protected processNetlinkMessage(Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;J)V
    .registers 4

    .line 1572
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$AddressUpdateMonitor;->mNetlinkMessageConsumer:Ljava/util/function/Consumer;

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method
