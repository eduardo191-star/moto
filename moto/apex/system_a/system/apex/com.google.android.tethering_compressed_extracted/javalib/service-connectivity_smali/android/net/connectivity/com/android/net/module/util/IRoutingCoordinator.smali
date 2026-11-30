.class public interface abstract Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;
.super Ljava/lang/Object;
.source "IRoutingCoordinator.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator$Stub;
    }
.end annotation


# virtual methods
.method public abstract addInterfaceForward(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract addInterfaceToNetwork(ILjava/lang/String;)V
.end method

.method public abstract addRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V
.end method

.method public abstract maybeRemoveDeprecatedUpstreams()V
.end method

.method public abstract releaseDownstream(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V
.end method

.method public abstract removeInterfaceForward(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract removeInterfaceFromNetwork(ILjava/lang/String;)V
.end method

.method public abstract removeRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V
.end method

.method public abstract removeUpstreamPrefix(Landroid/net/Network;)V
.end method

.method public abstract requestDownstreamAddress(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
.end method

.method public abstract requestStickyDownstreamAddress(IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
.end method

.method public abstract updateRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V
.end method

.method public abstract updateUpstreamPrefix(Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V
.end method
