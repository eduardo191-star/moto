.class public interface abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;
.super Ljava/lang/Object;
.source "MdnsSocketProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SocketCallback"
.end annotation


# virtual methods
.method public onAddressesChanged(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;)V
    .registers 4

    .line 0
    return-void
.end method

.method public abstract onInterfaceDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
.end method

.method public onNetworkWithNoSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onNoSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 2

    .line 0
    return-void
.end method

.method public abstract onSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;)V
.end method
