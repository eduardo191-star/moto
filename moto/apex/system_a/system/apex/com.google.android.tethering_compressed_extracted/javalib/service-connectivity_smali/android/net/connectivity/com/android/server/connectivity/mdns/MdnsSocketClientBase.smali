.class public interface abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;
.super Ljava/lang/Object;
.source "MdnsSocketClientBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;
    }
.end annotation


# virtual methods
.method public abstract getLooper()Landroid/os/Looper;
.end method

.method public abstract notifyNetworkRequested(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;)V
.end method

.method public abstract notifyNetworkUnrequested(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V
.end method

.method public abstract notifyOffloadStart(Ljava/lang/String;)V
.end method

.method public abstract notifyOffloadStop(Ljava/lang/String;)V
.end method

.method public abstract sendPacketRequestingMulticastResponse(Ljava/util/List;Z)V
.end method

.method public abstract sendPacketRequestingUnicastResponse(Ljava/util/List;Z)V
.end method

.method public startDiscovery()V
    .registers 1

    .line 0
    return-void
.end method

.method public stopDiscovery()V
    .registers 1

    .line 0
    return-void
.end method

.method public abstract supportsRequestingSpecificNetworks()Z
.end method
