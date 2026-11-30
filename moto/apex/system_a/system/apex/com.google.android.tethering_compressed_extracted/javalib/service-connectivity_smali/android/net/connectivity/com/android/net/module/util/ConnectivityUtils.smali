.class public abstract Landroid/net/connectivity/com/android/net/module/util/ConnectivityUtils;
.super Ljava/lang/Object;
.source "ConnectivityUtils.java"


# direct methods
.method public static isIPv6ULA(Ljava/net/InetAddress;)Z
    .registers 3

    .line 46
    instance-of v0, p0, Ljava/net/Inet6Address;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 47
    invoke-virtual {p0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p0

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xfe

    const/16 v0, 0xfc

    if-ne p0, v0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    return v1
.end method
