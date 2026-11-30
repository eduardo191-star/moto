.class public abstract Lcom/android/wifi/x/android/net/ip/IpClientUtil;
.super Ljava/lang/Object;
.source "IpClientUtil.java"


# direct methods
.method public static dumpIpClient(Lcom/android/wifi/x/android/net/ip/IIpClient;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 224
    const-string p0, "IpClient logs have moved to dumpsys network_stack"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public static makeIpClient(Landroid/content/Context;Ljava/lang/String;Lcom/android/wifi/x/android/net/ip/IpClientCallbacks;)V
    .registers 4

    .line 80
    invoke-static {}, Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;->getInstance()Lcom/android/wifi/x/android/net/networkstack/ModuleNetworkStackClient;

    move-result-object p0

    new-instance v0, Lcom/android/wifi/x/android/net/ip/IpClientUtil$IpClientCallbacksProxy;

    invoke-direct {v0, p2}, Lcom/android/wifi/x/android/net/ip/IpClientUtil$IpClientCallbacksProxy;-><init>(Lcom/android/wifi/x/android/net/ip/IpClientCallbacks;)V

    .line 81
    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/android/net/networkstack/NetworkStackClientBase;->makeIpClient(Ljava/lang/String;Lcom/android/wifi/x/android/net/ip/IIpClientCallbacks;)V

    return-void
.end method
