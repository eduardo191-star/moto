.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender$Dependencies;
.super Ljava/lang/Object;
.source "MdnsReplySender.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createRawDnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)[B
    .registers 3

    .line 114
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->createRawDnsPacket([BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;)[B

    move-result-object p0

    return-object p0
.end method

.method public removeEqualMessages(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 4

    .line 106
    invoke-virtual {p1, p2, p3}, Landroid/os/Handler;->removeEqualMessages(ILjava/lang/Object;)V

    return-void
.end method

.method public removeMessages(Landroid/os/Handler;I)V
    .registers 3

    .line 98
    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public sendMessageDelayed(Landroid/os/Handler;Landroid/os/Message;J)V
    .registers 5

    .line 91
    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method
