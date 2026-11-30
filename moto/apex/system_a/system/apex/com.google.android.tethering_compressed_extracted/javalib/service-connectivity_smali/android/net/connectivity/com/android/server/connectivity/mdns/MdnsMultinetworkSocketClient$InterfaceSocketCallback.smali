.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;
.super Ljava/lang/Object;
.source "MdnsMultinetworkSocketClient.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InterfaceSocketCallback"
.end annotation


# instance fields
.field private final mActiveSocketKeys:Landroid/util/ArrayMap;

.field private final mSocketCreationCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveSocketKeys(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSocketCreationCallback(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mSocketCreationCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;

    return-object p0
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;)V
    .registers 3

    .line 80
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    .line 81
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mSocketCreationCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;

    return-void
.end method

.method private handleSocketUnrequested(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 4

    .line 132
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 136
    :cond_9
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    .line 140
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->-$$Nest$misSocketKeyActive(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Z

    move-result v1

    if-nez v1, :cond_26

    if-nez v0, :cond_21

    .line 141
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->isOffloadActive(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 143
    :cond_21
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mSocketCreationCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;->onSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    :cond_26
    return-void
.end method

.method private isOffloadActive(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Z
    .registers 4

    .line 85
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->-$$Nest$fgetmOffloadCallbackCountPerInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;)Landroid/util/ArrayMap;

    move-result-object p0

    .line 86
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 85
    invoke-virtual {p0, p1, v1}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-lez p0, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    return v0
.end method


# virtual methods
.method public onInterfaceDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
    .registers 4

    .line 125
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mSocketCreationCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;

    invoke-interface {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;->onSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    .line 127
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->-$$Nest$mmaybeCleanupPacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    return-void
.end method

.method onNetworkUnrequested()V
    .registers 5

    .line 148
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_27

    .line 150
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 151
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    .line 152
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->handleSocketUnrequested(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    if-eqz v2, :cond_24

    .line 154
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    invoke-static {v3, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->-$$Nest$mmaybeCleanupPacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    :cond_24
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_27
    return-void
.end method

.method public onNetworkWithNoSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 3

    .line 116
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->isOffloadActive(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 118
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mSocketCreationCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;->onSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    :cond_10
    return-void
.end method

.method public onNoSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 4

    .line 108
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->isOffloadActive(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 110
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mSocketCreationCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;->onNoSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    :cond_11
    return-void
.end method

.method public onSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;)V
    .registers 5

    .line 95
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    invoke-static {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->-$$Nest$fgetmSocketPacketHandlers(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;)Landroid/util/ArrayMap;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$ReadPacketHandler;

    if-nez p3, :cond_1e

    .line 98
    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$ReadPacketHandler;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    invoke-direct {p3, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$ReadPacketHandler;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    .line 99
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->-$$Nest$fgetmSocketPacketHandlers(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0, p1, p3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    :cond_1e
    invoke-virtual {p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->addPacketHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$PacketHandler;)V

    .line 102
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mActiveSocketKeys:Landroid/util/ArrayMap;

    invoke-virtual {p3, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;->mSocketCreationCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;->onSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void
.end method
