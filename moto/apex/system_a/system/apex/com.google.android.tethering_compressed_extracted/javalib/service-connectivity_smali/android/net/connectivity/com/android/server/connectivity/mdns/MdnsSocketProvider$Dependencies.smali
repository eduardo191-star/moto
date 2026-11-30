.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;
.super Ljava/lang/Object;
.source "MdnsSocketProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createMdnsInterfaceSocket(Ljava/net/NetworkInterface;ILandroid/os/Looper;[BLandroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;
    .registers 6

    .line 273
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;-><init>(Ljava/net/NetworkInterface;ILandroid/os/Looper;[BLandroid/net/connectivity/com/android/net/module/util/SharedLog;)V

    return-object p0
.end method

.method public createSocketNetlinkMonitor(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;)Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;
    .registers 4

    .line 298
    invoke-static {p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketNetLinkMonitorFactory;->createNetLinkMonitor(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;)Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;

    move-result-object p0

    return-object p0
.end method

.method public getNetworkInterfaceByName(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;
    .registers 2

    .line 265
    invoke-static {p1}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 266
    :cond_8
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;-><init>(Ljava/net/NetworkInterface;)V

    return-object p1
.end method

.method public getNetworkInterfaceIndexByName(Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)I
    .registers 5

    const/4 p0, -0x1

    .line 282
    :try_start_1
    invoke-static {p1}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v0
    :try_end_5
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_5} :catch_1e

    if-nez v0, :cond_19

    .line 288
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Interface not found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return p0

    .line 291
    :cond_19
    invoke-virtual {v0}, Ljava/net/NetworkInterface;->getIndex()I

    move-result p0

    return p0

    :catch_1e
    move-exception p1

    .line 284
    const-string v0, "Error querying interface"

    invoke-virtual {p2, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return p0
.end method
