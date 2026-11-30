.class public Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;
.super Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator$Stub;
.source "RoutingCoordinatorService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mForwardedInterfaces:Landroid/util/ArraySet;

.field private final mIfacesLock:Ljava/lang/Object;

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;

.field private final mPrivateAddressCoordinator:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;

.field private final mPrivateAddressCoordinatorLock:Ljava/lang/Object;


# direct methods
.method public static synthetic $r8$lambda$9YOsefDE9n9arQS-Xy_L5gZW-8U(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->lambda$maybeRemoveDeprecatedUpstreams$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$DmYZQ6yonqG3DeMxByfvGJsKIQ8(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->lambda$requestDownstreamAddress$4(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$E0PBIXyj6oPLkIes67TCh2mGUPI(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->lambda$updateUpstreamPrefix$0(Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nHe02Owtb8tggnJfldXiAvlcSR8(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->lambda$requestStickyDownstreamAddress$3(IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$stwWttMxyL6FAFM-mLPcYPOiTbI(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/Network;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->lambda$removeUpstreamPrefix$1(Landroid/net/Network;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vjoQqAYrkGPjf6CLIDbREth2GVo(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->lambda$releaseDownstream$5(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 49
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/android/net/INetd;Ljava/util/function/Supplier;Landroid/content/Context;Z)V
    .registers 6

    .line 61
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;

    invoke-direct {v0, p3}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, p2, v0, p4}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;-><init>(Landroid/net/connectivity/android/net/INetd;Ljava/util/function/Supplier;Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/android/net/INetd;Ljava/util/function/Supplier;Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/connectivity/android/net/INetd;",
            "Ljava/util/function/Supplier<",
            "[",
            "Landroid/net/Network;",
            ">;",
            "Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;",
            "Z)V"
        }
    .end annotation

    .line 69
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator$Stub;-><init>()V

    .line 52
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinatorLock:Ljava/lang/Object;

    .line 148
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mIfacesLock:Ljava/lang/Object;

    .line 175
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mForwardedInterfaces:Landroid/util/ArraySet;

    .line 70
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 71
    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;

    invoke-direct {p1, p2, p3, p4}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;-><init>(Ljava/util/function/Supplier;Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;Z)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinator:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;

    return-void
.end method

.method private synthetic lambda$maybeRemoveDeprecatedUpstreams$2()V
    .registers 2

    .line 282
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinatorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 283
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinator:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->maybeRemoveDeprecatedUpstreams()V

    .line 284
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method private synthetic lambda$releaseDownstream$5(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V
    .registers 3

    .line 333
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinatorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 334
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinator:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->releaseDownstream(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V

    .line 335
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method private synthetic lambda$removeUpstreamPrefix$1(Landroid/net/Network;)V
    .registers 3

    .line 271
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinatorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 272
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinator:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->removeUpstreamPrefix(Landroid/net/Network;)V

    .line 273
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method private synthetic lambda$requestDownstreamAddress$4(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
    .registers 3

    .line 321
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinatorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 322
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinator:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->requestDownstreamAddress(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    .line 323
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method private synthetic lambda$requestStickyDownstreamAddress$3(IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
    .registers 5

    .line 303
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinatorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 304
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinator:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->requestStickyDownstreamAddress(IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    .line 306
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method private synthetic lambda$updateUpstreamPrefix$0(Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V
    .registers 5

    .line 259
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinatorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 260
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mPrivateAddressCoordinator:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->updateUpstreamPrefix(Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V

    .line 261
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method


# virtual methods
.method public addInterfaceForward(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 188
    const-string v0, "Forward already exists between ifaces "

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Adding interface forward "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2192 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mIfacesLock:Ljava/lang/Object;

    monitor-enter v2

    .line 192
    :try_start_26
    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mForwardedInterfaces:Landroid/util/ArraySet;

    invoke-virtual {v3}, Landroid/util/ArraySet;->size()I

    move-result v3

    if-nez v3, :cond_38

    .line 193
    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    const-string v4, "RoutingCoordinator"

    invoke-interface {v3, v4}, Landroid/net/connectivity/android/net/INetd;->ipfwdEnableForwarding(Ljava/lang/String;)V

    goto :goto_38

    :catchall_36
    move-exception p0

    goto :goto_6d

    .line 195
    :cond_38
    :goto_38
    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;

    invoke-direct {v3, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    iget-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mForwardedInterfaces:Landroid/util/ArraySet;

    invoke-virtual {v4, v3}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5c

    .line 198
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2192 "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    :cond_5c
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mForwardedInterfaces:Landroid/util/ArraySet;

    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 203
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->tetherAddForward(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->ipfwdAddInterfaceForward(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    monitor-exit v2

    return-void

    :goto_6d
    monitor-exit v2
    :try_end_6e
    .catchall {:try_start_26 .. :try_end_6e} :catchall_36

    throw p0
.end method

.method public addInterfaceToNetwork(ILjava/lang/String;)V
    .registers 3

    .line 130
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->networkAddInterface(ILjava/lang/String;)V

    return-void
.end method

.method public addRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V
    .registers 3

    .line 86
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->networkAddRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V

    return-void
.end method

.method public maybeRemoveDeprecatedUpstreams()V
    .registers 2

    .line 280
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    return-void
.end method

.method public releaseDownstream(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V
    .registers 3

    .line 330
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    return-void
.end method

.method public removeInterfaceForward(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 218
    const-string v0, "No forward set up between interfaces "

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Removing interface forward "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2192 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mIfacesLock:Ljava/lang/Object;

    monitor-enter v2

    .line 222
    :try_start_26
    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;

    invoke-direct {v3, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$ForwardingPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    iget-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mForwardedInterfaces:Landroid/util/ArraySet;

    invoke-virtual {v4, v3}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4e

    .line 232
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2192 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    monitor-exit v2

    return-void

    :catchall_4c
    move-exception p0

    goto :goto_80

    .line 235
    :cond_4e
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mForwardedInterfaces:Landroid/util/ArraySet;

    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z
    :try_end_53
    .catchall {:try_start_26 .. :try_end_53} :catchall_4c

    .line 237
    :try_start_53
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->ipfwdRemoveInterfaceForward(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_53 .. :try_end_58} :catch_59
    .catch Landroid/os/ServiceSpecificException; {:try_start_53 .. :try_end_58} :catch_59
    .catchall {:try_start_53 .. :try_end_58} :catchall_4c

    goto :goto_61

    :catch_59
    move-exception v0

    .line 239
    :try_start_5a
    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->TAG:Ljava/lang/String;

    const-string v3, "Exception in ipfwdRemoveInterfaceForward"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_61
    .catchall {:try_start_5a .. :try_end_61} :catchall_4c

    .line 242
    :goto_61
    :try_start_61
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->tetherRemoveForward(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_66
    .catch Landroid/os/RemoteException; {:try_start_61 .. :try_end_66} :catch_67
    .catch Landroid/os/ServiceSpecificException; {:try_start_61 .. :try_end_66} :catch_67
    .catchall {:try_start_61 .. :try_end_66} :catchall_4c

    goto :goto_6f

    :catch_67
    move-exception p1

    .line 244
    :try_start_68
    sget-object p2, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->TAG:Ljava/lang/String;

    const-string v0, "Exception in tetherRemoveForward"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 246
    :goto_6f
    iget-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mForwardedInterfaces:Landroid/util/ArraySet;

    invoke-virtual {p1}, Landroid/util/ArraySet;->size()I

    move-result p1

    if-nez p1, :cond_7e

    .line 247
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    const-string p1, "RoutingCoordinator"

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/INetd;->ipfwdDisableForwarding(Ljava/lang/String;)V

    .line 249
    :cond_7e
    monitor-exit v2

    return-void

    :goto_80
    monitor-exit v2
    :try_end_81
    .catchall {:try_start_68 .. :try_end_81} :catchall_4c

    throw p0
.end method

.method public removeInterfaceFromNetwork(ILjava/lang/String;)V
    .registers 3

    .line 145
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->networkRemoveInterface(ILjava/lang/String;)V

    return-void
.end method

.method public removeRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V
    .registers 3

    .line 100
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->networkRemoveRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V

    return-void
.end method

.method public removeUpstreamPrefix(Landroid/net/Network;)V
    .registers 3

    .line 268
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/Network;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    return-void
.end method

.method public requestDownstreamAddress(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
    .registers 3

    .line 318
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/LinkAddress;

    return-object p0
.end method

.method public requestStickyDownstreamAddress(IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
    .registers 5

    .line 300
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/LinkAddress;

    return-object p0
.end method

.method public updateRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V
    .registers 3

    .line 114
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/INetd;->networkUpdateRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V

    return-void
.end method

.method public updateUpstreamPrefix(Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V
    .registers 5

    .line 257
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService$$ExternalSyntheticLambda5;-><init>(Landroid/net/connectivity/com/android/net/module/util/RoutingCoordinatorService;Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingRunnable;)V

    return-void
.end method
