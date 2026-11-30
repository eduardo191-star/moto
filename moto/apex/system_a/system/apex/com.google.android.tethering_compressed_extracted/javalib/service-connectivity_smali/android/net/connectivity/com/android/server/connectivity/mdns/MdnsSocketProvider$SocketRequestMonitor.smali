.class public interface abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;
.super Ljava/lang/Object;
.source "MdnsSocketProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SocketRequestMonitor"
.end annotation


# virtual methods
.method public abstract onSocketDestroyed(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
.end method

.method public abstract onSocketRequestFulfilled(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[I)V
.end method
