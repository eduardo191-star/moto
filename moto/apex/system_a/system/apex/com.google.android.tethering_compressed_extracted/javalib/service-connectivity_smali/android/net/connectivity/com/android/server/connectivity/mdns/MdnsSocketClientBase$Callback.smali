.class public interface abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;
.super Ljava/lang/Object;
.source "MdnsSocketClientBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract onFailedToParseMdnsResponse(IILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
.end method

.method public abstract onResponseReceived(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
.end method
