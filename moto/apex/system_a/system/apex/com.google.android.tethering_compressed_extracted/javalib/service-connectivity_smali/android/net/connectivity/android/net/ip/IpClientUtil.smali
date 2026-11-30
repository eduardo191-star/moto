.class public abstract Landroid/net/connectivity/android/net/ip/IpClientUtil;
.super Ljava/lang/Object;
.source "IpClientUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;
    }
.end annotation


# direct methods
.method public static makeIpClient(Landroid/content/Context;Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IpClientCallbacks;)V
    .registers 4

    .line 80
    invoke-static {}, Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;->getInstance()Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;

    move-result-object p0

    new-instance v0, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;

    invoke-direct {v0, p2}, Landroid/net/connectivity/android/net/ip/IpClientUtil$IpClientCallbacksProxy;-><init>(Landroid/net/connectivity/android/net/ip/IpClientCallbacks;)V

    .line 81
    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->makeIpClient(Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;)V

    return-void
.end method
