.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$ReadPacketHandler;
.super Ljava/lang/Object;
.source "MdnsMultinetworkSocketClient.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadPacketHandler"
.end annotation


# instance fields
.field private final mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 3

    .line 194
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$ReadPacketHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$ReadPacketHandler;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    return-void
.end method


# virtual methods
.method public handlePacket([BILjava/net/InetSocketAddress;)V
    .registers 4

    .line 200
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$ReadPacketHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$ReadPacketHandler;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    invoke-static {p3, p1, p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->-$$Nest$mprocessResponsePacket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;[BILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void
.end method
