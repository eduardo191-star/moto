.class public abstract Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetService;
.super Ljava/lang/Object;
.source "EthernetService.java"


# direct methods
.method public static create(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;
    .registers 6

    .line 40
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "EthernetServiceThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 41
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 42
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 43
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-direct {v0, v1, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    .line 44
    new-instance v2, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;

    new-instance v3, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    .line 45
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetService;->getNetd(Landroid/content/Context;)Landroid/net/connectivity/android/net/INetd;

    move-result-object v4

    invoke-direct {v3, p0, v1, v0, v4}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;Landroid/net/connectivity/android/net/INetd;)V

    invoke-direct {v2, p0, v1, v3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetServiceImpl;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)V

    return-object v2
.end method

.method private static getNetd(Landroid/content/Context;)Landroid/net/connectivity/android/net/INetd;
    .registers 2

    .line 33
    const-string v0, "netd"

    .line 34
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    invoke-static {p0}, Landroid/net/connectivity/android/net/INetd$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetd;

    move-result-object p0

    .line 35
    const-string v0, "could not get netd instance"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    return-object p0
.end method
