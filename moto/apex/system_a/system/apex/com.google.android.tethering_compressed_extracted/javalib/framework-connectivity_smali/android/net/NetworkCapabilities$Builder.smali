.class public final Landroid/net/NetworkCapabilities$Builder;
.super Ljava/lang/Object;
.source "NetworkCapabilities.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/NetworkCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mCaps:Landroid/net/NetworkCapabilities;


# direct methods
.method public constructor whitelist <init>()V
    .registers 2

    .line 3101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3102
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities;-><init>()V

    iput-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    .line 3103
    return-void
.end method

.method public constructor whitelist <init>(Landroid/net/NetworkCapabilities;)V
    .registers 3
    .param p1, "nc"    # Landroid/net/NetworkCapabilities;

    .line 3108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3109
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3110
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0, p1}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    iput-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    .line 3111
    return-void
.end method

.method public static whitelist withoutDefaultCapabilities()Landroid/net/NetworkCapabilities$Builder;
    .registers 2

    .line 3118
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities;-><init>()V

    .line 3119
    .local v0, "nc":Landroid/net/NetworkCapabilities;
    invoke-static {v0}, Landroid/net/NetworkCapabilities;->-$$Nest$mremoveDefaultCapabilites(Landroid/net/NetworkCapabilities;)Landroid/net/NetworkCapabilities;

    .line 3120
    new-instance v1, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v1, v0}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    return-object v1
.end method


# virtual methods
.method public whitelist addCapability(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 4
    .param p1, "capability"    # I

    .line 3167
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/net/NetworkCapabilities;->setCapability(IZ)Landroid/net/NetworkCapabilities;

    .line 3168
    return-object p0
.end method

.method public whitelist addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "enterpriseId"    # I

    .line 3234
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->addEnterpriseId(I)Landroid/net/NetworkCapabilities;

    .line 3235
    return-object p0
.end method

.method public blacklist addForbiddenCapability(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "capability"    # I

    .line 3202
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->addForbiddenCapability(I)V

    .line 3203
    return-object p0
.end method

.method public whitelist addTransportType(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "transportType"    # I

    .line 3139
    invoke-static {p1}, Landroid/net/NetworkCapabilities;->-$$Nest$smcheckValidTransportType(I)V

    .line 3140
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->addTransportType(I)Landroid/net/NetworkCapabilities;

    .line 3141
    return-object p0
.end method

.method public whitelist build()Landroid/net/NetworkCapabilities;
    .registers 3

    .line 3553
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getOwnerUid()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_24

    .line 3554
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getAdministratorUids()[I

    move-result-object v0

    iget-object v1, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->getOwnerUid()I

    move-result v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([II)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_24

    .line 3555
    :cond_1c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The owner UID must be included in  administrator UIDs."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3560
    :cond_24
    :goto_24
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getEnterpriseIds()[I

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_40

    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    .line 3561
    const/16 v1, 0x1d

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_38

    goto :goto_40

    .line 3562
    :cond_38
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Enterprise capability identifier is applicable only with ENTERPRISE capability."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3565
    :cond_40
    :goto_40
    new-instance v0, Landroid/net/NetworkCapabilities;

    iget-object v1, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    return-object v0
.end method

.method public whitelist removeCapability(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 4
    .param p1, "capability"    # I

    .line 3179
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/net/NetworkCapabilities;->setCapability(IZ)Landroid/net/NetworkCapabilities;

    .line 3180
    return-object p0
.end method

.method public whitelist removeEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "enterpriseId"    # I

    .line 3248
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-static {v0, p1}, Landroid/net/NetworkCapabilities;->-$$Nest$mremoveEnterpriseId(Landroid/net/NetworkCapabilities;I)Landroid/net/NetworkCapabilities;

    .line 3249
    return-object p0
.end method

.method public blacklist removeForbiddenCapability(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "capability"    # I

    .line 3217
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->removeForbiddenCapability(I)Landroid/net/NetworkCapabilities;

    .line 3218
    return-object p0
.end method

.method public whitelist removeTransportType(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "transportType"    # I

    .line 3154
    invoke-static {p1}, Landroid/net/NetworkCapabilities;->-$$Nest$smcheckValidTransportType(I)V

    .line 3155
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->removeTransportType(I)Landroid/net/NetworkCapabilities;

    .line 3156
    return-object p0
.end method

.method public whitelist setAdministratorUids([I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "administratorUids"    # [I

    .line 3299
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3300
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setAdministratorUids([I)Landroid/net/NetworkCapabilities;

    .line 3301
    return-object p0
.end method

.method public blacklist setAllowedUids(Ljava/util/Set;)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/net/NetworkCapabilities$Builder;"
        }
    .end annotation

    .line 3519
    .local p1, "uids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3520
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setAllowedUids(Ljava/util/Set;)V

    .line 3521
    return-object p0
.end method

.method public whitelist setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "downKbps"    # I

    .line 3344
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities;

    .line 3345
    return-object p0
.end method

.method public whitelist setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "upKbps"    # I

    .line 3323
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities;

    .line 3324
    return-object p0
.end method

.method public whitelist setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "specifier"    # Landroid/net/NetworkSpecifier;

    .line 3361
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities;

    .line 3362
    return-object p0
.end method

.method public whitelist setOwnerUid(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "ownerUid"    # I

    .line 3266
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setOwnerUid(I)Landroid/net/NetworkCapabilities;

    .line 3267
    return-object p0
.end method

.method public whitelist setRequestorPackageName(Ljava/lang/String;)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 3448
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setRequestorPackageName(Ljava/lang/String;)Landroid/net/NetworkCapabilities;

    .line 3449
    return-object p0
.end method

.method public whitelist setRequestorUid(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "uid"    # I

    .line 3432
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setRequestorUid(I)Landroid/net/NetworkCapabilities;

    .line 3433
    return-object p0
.end method

.method public whitelist setSignalStrength(I)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "signalStrength"    # I

    .line 3400
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setSignalStrength(I)Landroid/net/NetworkCapabilities;

    .line 3401
    return-object p0
.end method

.method public whitelist setSsid(Ljava/lang/String;)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "ssid"    # Ljava/lang/String;

    .line 3416
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setSSID(Ljava/lang/String;)Landroid/net/NetworkCapabilities;

    .line 3417
    return-object p0
.end method

.method public whitelist setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/net/NetworkCapabilities$Builder;"
        }
    .end annotation

    .line 3467
    .local p1, "subIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkCapabilities;

    .line 3468
    return-object p0
.end method

.method public whitelist setTransportInfo(Landroid/net/TransportInfo;)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .param p1, "info"    # Landroid/net/TransportInfo;

    .line 3374
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setTransportInfo(Landroid/net/TransportInfo;)Landroid/net/NetworkCapabilities;

    .line 3375
    return-object p0
.end method

.method public blacklist setUids(Ljava/util/Set;)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;>;)",
            "Landroid/net/NetworkCapabilities$Builder;"
        }
    .end annotation

    .line 3482
    .local p1, "uids":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Range<Ljava/lang/Integer;>;>;"
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setUids(Ljava/util/Set;)Landroid/net/NetworkCapabilities;

    .line 3483
    return-object p0
.end method

.method public whitelist setUnderlyingNetworks(Ljava/util/List;)Landroid/net/NetworkCapabilities$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Network;",
            ">;)",
            "Landroid/net/NetworkCapabilities$Builder;"
        }
    .end annotation

    .line 3542
    .local p1, "networks":Ljava/util/List;, "Ljava/util/List<Landroid/net/Network;>;"
    iget-object v0, p0, Landroid/net/NetworkCapabilities$Builder;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setUnderlyingNetworks(Ljava/util/List;)V

    .line 3543
    return-object p0
.end method
