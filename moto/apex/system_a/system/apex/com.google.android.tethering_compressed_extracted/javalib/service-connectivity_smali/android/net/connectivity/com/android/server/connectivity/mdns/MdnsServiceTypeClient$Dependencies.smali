.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;
.super Ljava/lang/Object;
.source "MdnsServiceTypeClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 407
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createScheduler(Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;
    .registers 2

    .line 461
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SchedulerFactory;->createScheduler(Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    move-result-object p0

    return-object p0
.end method

.method public getDatagramPacketsFromMdnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/net/InetSocketAddress;Z)Ljava/util/List;
    .registers 5

    if-eqz p4, :cond_7

    .line 448
    invoke-static {p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->createQueryDatagramPackets([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/net/InetSocketAddress;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 451
    :cond_7
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->createRawDnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)[B

    move-result-object p0

    .line 452
    new-instance p1, Ljava/net/DatagramPacket;

    const/4 p2, 0x0

    array-length p4, p0

    invoke-direct {p1, p0, p2, p4, p3}, Ljava/net/DatagramPacket;-><init>([BIILjava/net/SocketAddress;)V

    invoke-static {p1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hasMessages(Landroid/os/Handler;I)Z
    .registers 3

    .line 427
    invoke-virtual {p1, p2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p0

    return p0
.end method

.method public removeMessages(Landroid/os/Handler;I)V
    .registers 3

    .line 420
    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public sendMessage(Landroid/os/Handler;Landroid/os/Message;)V
    .registers 3

    .line 434
    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public sendMessageDelayed(Landroid/os/Handler;Landroid/os/Message;J)V
    .registers 5

    .line 413
    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method
