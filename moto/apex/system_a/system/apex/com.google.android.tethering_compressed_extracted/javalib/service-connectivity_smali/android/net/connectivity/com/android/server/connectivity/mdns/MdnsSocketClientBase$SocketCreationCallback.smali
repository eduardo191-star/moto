.class public interface abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;
.super Ljava/lang/Object;
.source "MdnsSocketClientBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SocketCreationCallback"
.end annotation


# virtual methods
.method public abstract onNoSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
.end method

.method public abstract onSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
.end method

.method public abstract onSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
.end method
