.class public abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketNetLinkMonitorFactory;
.super Ljava/lang/Object;
.source "SocketNetLinkMonitorFactory.java"


# direct methods
.method public static createNetLinkMonitor(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;)Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;
    .registers 4

    .line 35
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/SocketNetlinkMonitor;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/internal/SocketNetlinkMonitor;-><init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;)V

    return-object v0
.end method
