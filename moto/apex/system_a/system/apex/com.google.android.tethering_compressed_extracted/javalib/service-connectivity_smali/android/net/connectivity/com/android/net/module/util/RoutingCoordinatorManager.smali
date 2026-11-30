.class public Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;
.super Ljava/lang/Object;
.source "RoutingCoordinatorManager.java"


# instance fields
.field final mContext:Landroid/content/Context;

.field final mService:Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/IBinder;)V
    .registers 3

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;->mContext:Landroid/content/Context;

    .line 49
    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;->mService:Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;

    return-void
.end method


# virtual methods
.method public releaseDownstream(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V
    .registers 2

    .line 186
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;->mService:Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->releaseDownstream(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 188
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public requestDownstreamAddress(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
    .registers 2

    .line 177
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorManager;->mService:Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->requestDownstreamAddress(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object p0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception p0

    .line 179
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method
