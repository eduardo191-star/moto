.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;
.super Ljava/lang/Object;
.source "NetworkInterfaceWrapper.java"


# instance fields
.field private final networkInterface:Ljava/net/NetworkInterface;


# direct methods
.method public constructor <init>(Ljava/net/NetworkInterface;)V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->networkInterface:Ljava/net/NetworkInterface;

    return-void
.end method


# virtual methods
.method public getIndex()I
    .registers 1

    .line 67
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->networkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->getIndex()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 62
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->networkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNetworkInterface()Ljava/net/NetworkInterface;
    .registers 1

    .line 33
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->networkInterface:Ljava/net/NetworkInterface;

    return-object p0
.end method

.method public isLoopback()Z
    .registers 1

    .line 41
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->networkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result p0

    return p0
.end method

.method public isUp()Z
    .registers 1

    .line 37
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->networkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->isUp()Z

    move-result p0

    return p0
.end method

.method public isVirtual()Z
    .registers 1

    .line 49
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->networkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->isVirtual()Z

    move-result p0

    return p0
.end method

.method public supportsMulticast()Z
    .registers 1

    .line 53
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->networkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {p0}, Ljava/net/NetworkInterface;->supportsMulticast()Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 72
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->networkInterface:Ljava/net/NetworkInterface;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
