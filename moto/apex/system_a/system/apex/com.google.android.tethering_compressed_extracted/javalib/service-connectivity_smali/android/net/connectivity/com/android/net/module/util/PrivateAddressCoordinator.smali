.class public Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;
.super Ljava/lang/Object;
.source "PrivateAddressCoordinator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;,
        Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;,
        Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;
    }
.end annotation


# instance fields
.field private final mCachedAddresses:Landroid/util/ArrayMap;

.field private final mDeps:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;

.field private final mDownstreams:Landroid/util/ArrayMap;

.field private final mGetAllNetworksSupplier:Ljava/util/function/Supplier;

.field private final mRandom:Ljava/util/Random;

.field private final mTetheringPrefixes:Ljava/util/List;

.field private final mUpstreamPrefixMap:Landroid/util/ArrayMap;


# direct methods
.method public constructor <init>(Ljava/util/function/Supplier;Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "[",
            "Landroid/net/Network;",
            ">;",
            "Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;",
            "Z)V"
        }
    .end annotation

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mDownstreams:Landroid/util/ArrayMap;

    .line 122
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mUpstreamPrefixMap:Landroid/util/ArrayMap;

    .line 123
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mGetAllNetworksSupplier:Ljava/util/function/Supplier;

    .line 124
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mDeps:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;

    .line 125
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mCachedAddresses:Landroid/util/ArrayMap;

    const/4 p2, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-nez p3, :cond_30

    .line 128
    new-instance p3, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;

    invoke-direct {p3, v1, v0, p2}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;-><init>(IILandroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator-IA;)V

    new-instance v2, Landroid/net/LinkAddress;

    const-string v3, "192.168.44.1/24"

    invoke-direct {v2, v3}, Landroid/net/LinkAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    :cond_30
    new-instance p3, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;

    const/4 v2, 0x3

    invoke-direct {p3, v2, v1, p2}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;-><init>(IILandroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator-IA;)V

    new-instance p2, Landroid/net/LinkAddress;

    const-string v3, "192.168.49.1/24"

    invoke-direct {p2, v3}, Landroid/net/LinkAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    new-instance p1, Ljava/util/ArrayList;

    new-array p2, v2, [Landroid/net/IpPrefix;

    new-instance p3, Landroid/net/IpPrefix;

    const-string v2, "192.168.0.0/16"

    invoke-direct {p3, v2}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object p3, p2, v2

    new-instance p3, Landroid/net/IpPrefix;

    const-string v2, "172.16.0.0/12"

    invoke-direct {p3, v2}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    aput-object p3, p2, v0

    new-instance p3, Landroid/net/IpPrefix;

    const-string v0, "10.0.0.0/8"

    invoke-direct {p3, v0}, Landroid/net/IpPrefix;-><init>(Ljava/lang/String;)V

    aput-object p3, p2, v1

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mTetheringPrefixes:Ljava/util/List;

    .line 136
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mRandom:Ljava/util/Random;

    return-void
.end method

.method private static asIpPrefix(Landroid/net/LinkAddress;)Landroid/net/IpPrefix;
    .registers 3

    .line 410
    new-instance v0, Landroid/net/IpPrefix;

    invoke-virtual {p0}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {p0}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    return-object v0
.end method

.method private getConflictPrefix(Landroid/net/IpPrefix;)Landroid/net/IpPrefix;
    .registers 3

    .line 296
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->getConflictWithUpstream(Landroid/net/IpPrefix;)Landroid/net/IpPrefix;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 299
    :cond_7
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->getInUseDownstreamPrefix(Landroid/net/IpPrefix;)Landroid/net/IpPrefix;

    move-result-object p0

    return-object p0
.end method

.method private getConflictWithUpstream(Landroid/net/IpPrefix;)Landroid/net/IpPrefix;
    .registers 6

    const/4 v0, 0x0

    .line 369
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mUpstreamPrefixMap:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_2b

    .line 370
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mUpstreamPrefixMap:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 371
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/IpPrefix;

    .line 372
    invoke-direct {p0, p1, v2}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->isConflictPrefix(Landroid/net/IpPrefix;Landroid/net/IpPrefix;)Z

    move-result v3

    if-eqz v3, :cond_15

    return-object v2

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2b
    const/4 p0, 0x0

    return-object p0
.end method

.method private getInUseDownstreamPrefix(Landroid/net/IpPrefix;)Landroid/net/IpPrefix;
    .registers 5

    const/4 v0, 0x0

    .line 393
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mCachedAddresses:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_1f

    .line 394
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mCachedAddresses:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/LinkAddress;

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->asIpPrefix(Landroid/net/LinkAddress;)Landroid/net/IpPrefix;

    move-result-object v1

    .line 395
    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->isConflictPrefix(Landroid/net/IpPrefix;Landroid/net/IpPrefix;)Z

    move-result v2

    if-eqz v2, :cond_1c

    return-object v1

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 400
    :cond_1f
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mDownstreams:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/LinkAddress;

    .line 401
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->asIpPrefix(Landroid/net/LinkAddress;)Landroid/net/IpPrefix;

    move-result-object v1

    .line 403
    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->isConflictPrefix(Landroid/net/IpPrefix;Landroid/net/IpPrefix;)Z

    move-result v2

    if-eqz v2, :cond_29

    return-object v1

    :cond_40
    const/4 p0, 0x0

    return-object p0
.end method

.method private getIpv4Prefixes(Ljava/util/List;)Ljava/util/ArrayList;
    .registers 4

    .line 164
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 165
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LinkAddress;

    .line 166
    invoke-virtual {v0}, Landroid/net/LinkAddress;->isIpv4()Z

    move-result v1

    if-nez v1, :cond_1c

    goto :goto_9

    .line 168
    :cond_1c
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->asIpPrefix(Landroid/net/LinkAddress;)Landroid/net/IpPrefix;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_24
    return-object p0
.end method

.method private getPrefixBaseAddress(Landroid/net/IpPrefix;)I
    .registers 2

    .line 288
    invoke-virtual {p1}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object p0

    check-cast p0, Ljava/net/Inet4Address;

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/Inet4AddressUtils;->inet4AddressToIntHTH(Ljava/net/Inet4Address;)I

    move-result p0

    return p0
.end method

.method private getRandomPrefixIndex()I
    .registers 3

    .line 266
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mDeps:Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;

    const-string v1, "tether_force_random_prefix_base_selection"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Dependencies;->isFeatureNotChickenedOut(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 268
    :cond_c
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->getRandomInt()I

    move-result p0

    const v0, 0xffffff

    and-int/2addr p0, v0

    const v0, 0xfffff

    if-le p0, v0, :cond_1b

    const/4 p0, 0x2

    return p0

    :cond_1b
    const v0, 0xffff

    if-le p0, v0, :cond_22

    const/4 p0, 0x1

    return p0

    :cond_22
    return v1
.end method

.method private handleMaybePrefixConflict(Ljava/util/List;)V
    .registers 7

    .line 175
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mDownstreams:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_a
    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 176
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;

    .line 177
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/LinkAddress;

    .line 178
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->asIpPrefix(Landroid/net/LinkAddress;)Landroid/net/IpPrefix;

    move-result-object v1

    .line 180
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/IpPrefix;

    .line 181
    invoke-direct {p0, v4, v1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->isConflictPrefix(Landroid/net/IpPrefix;Landroid/net/IpPrefix;)Z

    move-result v4

    if-eqz v4, :cond_2a

    .line 183
    :try_start_3c
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;->getRequest()Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;->onIpv4PrefixConflict(Landroid/net/IpPrefix;)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_3c .. :try_end_43} :catch_a

    goto :goto_a

    :cond_44
    return-void
.end method

.method private isConflictPrefix(Landroid/net/IpPrefix;Landroid/net/IpPrefix;)Z
    .registers 4

    .line 383
    invoke-virtual {p2}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result p0

    invoke-virtual {p1}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v0

    if-ge p0, v0, :cond_13

    .line 384
    invoke-virtual {p1}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/net/IpPrefix;->contains(Ljava/net/InetAddress;)Z

    move-result p0

    return p0

    .line 387
    :cond_13
    invoke-virtual {p2}, Landroid/net/IpPrefix;->getAddress()Ljava/net/InetAddress;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/IpPrefix;->contains(Ljava/net/InetAddress;)Z

    move-result p0

    return p0
.end method

.method private isConflictWithUpstream(Landroid/net/IpPrefix;)Z
    .registers 2

    .line 379
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->getConflictWithUpstream(Landroid/net/IpPrefix;)Landroid/net/IpPrefix;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public chooseDownstreamAddress(Landroid/net/IpPrefix;)Landroid/net/LinkAddress;
    .registers 7

    .line 305
    invoke-virtual {p1}, Landroid/net/IpPrefix;->getPrefixLength()I

    move-result v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/Inet4AddressUtils;->prefixLengthToV4NetmaskIntHTH(I)I

    move-result v0

    .line 308
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->getPrefixBaseAddress(Landroid/net/IpPrefix;)I

    move-result p1

    const/4 v1, 0x0

    :goto_d
    const/16 v2, 0x14

    if-ge v1, v2, :cond_5f

    .line 313
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mRandom:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextInt()I

    move-result v2

    not-int v3, v0

    and-int/2addr v2, v3

    or-int/2addr v2, p1

    and-int/lit16 v3, v2, 0xff

    if-eqz v3, :cond_5c

    const/4 v4, 0x1

    if-eq v3, v4, :cond_5c

    const/16 v4, 0xff

    if-eq v3, v4, :cond_5c

    and-int/lit16 v3, v2, -0x100

    const/high16 v4, -0x3f580000    # -5.25f

    if-eq v3, v4, :cond_5c

    const v4, -0x3f57ff00

    if-eq v3, v4, :cond_5c

    const v4, -0x3f57a800

    if-eq v3, v4, :cond_5c

    const v4, -0x3f579c00

    if-eq v3, v4, :cond_5c

    const/high16 v3, 0xa000000

    if-lt v2, v3, :cond_44

    const v3, 0xa0affff

    if-gt v2, v3, :cond_44

    goto :goto_5c

    .line 339
    :cond_44
    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/Inet4AddressUtils;->intToInet4AddressHTH(I)Ljava/net/Inet4Address;

    move-result-object v2

    .line 340
    new-instance v3, Landroid/net/IpPrefix;

    const/16 v4, 0x18

    invoke-direct {v3, v2, v4}, Landroid/net/IpPrefix;-><init>(Ljava/net/InetAddress;I)V

    .line 341
    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->getConflictPrefix(Landroid/net/IpPrefix;)Landroid/net/IpPrefix;

    move-result-object v3

    if-eqz v3, :cond_56

    goto :goto_5c

    .line 345
    :cond_56
    new-instance p0, Landroid/net/LinkAddress;

    invoke-direct {p0, v2, v4}, Landroid/net/LinkAddress;-><init>(Ljava/net/InetAddress;I)V

    return-object p0

    :cond_5c
    :goto_5c
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_5f
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRandomInt()I
    .registers 1

    .line 355
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mRandom:Ljava/util/Random;

    invoke-virtual {p0}, Ljava/util/Random;->nextInt()I

    move-result p0

    return p0
.end method

.method public maybeRemoveDeprecatedUpstreams()V
    .registers 3

    .line 203
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mUpstreamPrefixMap:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 206
    :cond_9
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mUpstreamPrefixMap:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 207
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mGetAllNetworksSupplier:Ljava/util/function/Supplier;

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/net/Network;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 209
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mUpstreamPrefixMap:Landroid/util/ArrayMap;

    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->removeAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public releaseDownstream(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V
    .registers 3

    .line 360
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mDownstreams:Landroid/util/ArrayMap;

    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;-><init>(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V

    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeUpstreamPrefix(Landroid/net/Network;)V
    .registers 2

    .line 195
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mUpstreamPrefixMap:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public requestDownstreamAddress(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
    .registers 7

    .line 249
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;-><init>(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V

    .line 250
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->getRandomPrefixIndex()I

    move-result p1

    const/4 v1, 0x0

    .line 251
    :goto_a
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mTetheringPrefixes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_30

    .line 252
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mTetheringPrefixes:Ljava/util/List;

    add-int v3, p1, v1

    .line 253
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    rem-int/2addr v3, v4

    .line 252
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/IpPrefix;

    .line 254
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->chooseDownstreamAddress(Landroid/net/IpPrefix;)Landroid/net/LinkAddress;

    move-result-object v2

    if-eqz v2, :cond_2d

    .line 256
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mDownstreams:Landroid/util/ArrayMap;

    invoke-virtual {p0, v0, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2

    :cond_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_30
    const/4 p0, 0x0

    return-object p0
.end method

.method public requestStickyDownstreamAddress(IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;
    .registers 7

    .line 225
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;

    invoke-direct {v0, p3}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;-><init>(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V

    .line 226
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v2}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;-><init>(IILandroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator-IA;)V

    .line 230
    iget-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mCachedAddresses:Landroid/util/ArrayMap;

    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/LinkAddress;

    if-eqz p1, :cond_25

    .line 231
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->asIpPrefix(Landroid/net/LinkAddress;)Landroid/net/IpPrefix;

    move-result-object p2

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->isConflictWithUpstream(Landroid/net/IpPrefix;)Z

    move-result p2

    if-nez p2, :cond_25

    .line 232
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mDownstreams:Landroid/util/ArrayMap;

    invoke-virtual {p0, v0, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    .line 236
    :cond_25
    invoke-virtual {p0, p3}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->requestDownstreamAddress(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object p1

    if-eqz p1, :cond_30

    .line 238
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mCachedAddresses:Landroid/util/ArrayMap;

    invoke-virtual {p0, v1, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_30
    return-object p1
.end method

.method public updateUpstreamPrefix(Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V
    .registers 5

    if-eqz p2, :cond_d

    const/4 v0, 0x4

    .line 148
    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 149
    invoke-virtual {p0, p3}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->removeUpstreamPrefix(Landroid/net/Network;)V

    return-void

    .line 153
    :cond_d
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->getIpv4Prefixes(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    .line 154
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1f

    .line 155
    invoke-virtual {p0, p3}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->removeUpstreamPrefix(Landroid/net/Network;)V

    return-void

    .line 159
    :cond_1f
    iget-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->mUpstreamPrefixMap:Landroid/util/ArrayMap;

    invoke-virtual {p2, p3, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;->handleMaybePrefixConflict(Ljava/util/List;)V

    return-void
.end method
