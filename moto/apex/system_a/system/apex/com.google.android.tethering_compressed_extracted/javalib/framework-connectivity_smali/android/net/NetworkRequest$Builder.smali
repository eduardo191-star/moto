.class public Landroid/net/NetworkRequest$Builder;
.super Ljava/lang/Object;
.source "NetworkRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/NetworkRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field private static final blacklist VCN_SUPPORTED_CAPABILITIES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final greylist-max-o mNetworkCapabilities:Landroid/net/NetworkCapabilities;

.field private blacklist mShouldDeduceNotVcnManaged:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 16

    .line 301
    nop

    .line 302
    const/16 v0, 0x11

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 303
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 304
    const/16 v0, 0x13

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 305
    const/16 v0, 0xc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 306
    const/16 v0, 0x14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 307
    const/16 v0, 0xb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 308
    const/16 v0, 0xd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 309
    const/16 v0, 0x12

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 310
    const/16 v0, 0x15

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 311
    const/16 v0, 0xf

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 312
    const/16 v0, 0x18

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 313
    const/16 v0, 0x19

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 314
    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 315
    const/16 v0, 0x10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 316
    const/16 v0, 0x25

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array/range {v1 .. v15}, [Ljava/lang/Integer;

    move-result-object v0

    .line 301
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Landroid/net/NetworkRequest$Builder;->VCN_SUPPORTED_CAPABILITIES:Ljava/util/List;

    return-void
.end method

.method public constructor whitelist <init>()V
    .registers 3

    .line 327
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 322
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/NetworkRequest$Builder;->mShouldDeduceNotVcnManaged:Z

    .line 331
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities;-><init>()V

    iput-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 332
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->setSingleUid(I)Landroid/net/NetworkCapabilities;

    .line 333
    return-void
.end method

.method public constructor whitelist <init>(Landroid/net/NetworkRequest;)V
    .registers 3
    .param p1, "request"    # Landroid/net/NetworkRequest;

    .line 338
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 322
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/NetworkRequest$Builder;->mShouldDeduceNotVcnManaged:Z

    .line 339
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    iget-object v0, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    iput-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 344
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/NetworkRequest$Builder;->mShouldDeduceNotVcnManaged:Z

    .line 345
    return-void
.end method

.method private blacklist deduceNotVcnManagedCapability(Landroid/net/NetworkCapabilities;)V
    .registers 8
    .param p1, "nc"    # Landroid/net/NetworkCapabilities;

    .line 624
    iget-boolean v0, p0, Landroid/net/NetworkRequest$Builder;->mShouldDeduceNotVcnManaged:Z

    if-nez v0, :cond_5

    return-void

    .line 625
    :cond_5
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getCapabilities()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_1f

    aget v3, v0, v2

    .line 626
    .local v3, "cap":I
    sget-object v4, Landroid/net/NetworkRequest$Builder;->VCN_SUPPORTED_CAPABILITIES:Ljava/util/List;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1c

    return-void

    .line 625
    .end local v3    # "cap":I
    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 628
    :cond_1f
    const/16 v0, 0x1c

    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    .line 629
    return-void
.end method


# virtual methods
.method public whitelist addCapability(I)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .param p1, "capability"    # I

    .line 373
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->addCapability(I)Landroid/net/NetworkCapabilities;

    .line 374
    const/16 v0, 0x1c

    if-ne p1, v0, :cond_c

    .line 375
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/NetworkRequest$Builder;->mShouldDeduceNotVcnManaged:Z

    .line 377
    :cond_c
    return-object p0
.end method

.method public blacklist addForbiddenCapability(I)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .param p1, "capability"    # I
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 447
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->addForbiddenCapability(I)V

    .line 448
    return-object p0
.end method

.method public whitelist addTransportType(I)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .param p1, "transportType"    # I

    .line 495
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->addTransportType(I)Landroid/net/NetworkCapabilities;

    .line 496
    return-object p0
.end method

.method public whitelist build()Landroid/net/NetworkRequest;
    .registers 6

    .line 355
    new-instance v0, Landroid/net/NetworkCapabilities;

    iget-object v1, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 356
    .local v0, "nc":Landroid/net/NetworkCapabilities;
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->maybeMarkCapabilitiesRestricted()V

    .line 357
    invoke-direct {p0, v0}, Landroid/net/NetworkRequest$Builder;->deduceNotVcnManagedCapability(Landroid/net/NetworkCapabilities;)V

    .line 358
    new-instance v1, Landroid/net/NetworkRequest;

    const/4 v2, 0x0

    sget-object v3, Landroid/net/NetworkRequest$Type;->NONE:Landroid/net/NetworkRequest$Type;

    const/4 v4, -0x1

    invoke-direct {v1, v0, v4, v2, v3}, Landroid/net/NetworkRequest;-><init>(Landroid/net/NetworkCapabilities;IILandroid/net/NetworkRequest$Type;)V

    return-object v1
.end method

.method public whitelist clearCapabilities()Landroid/net/NetworkRequest$Builder;
    .registers 2

    .line 478
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->clearAll()V

    .line 481
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/NetworkRequest$Builder;->mShouldDeduceNotVcnManaged:Z

    .line 482
    return-object p0
.end method

.method public whitelist removeCapability(I)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .param p1, "capability"    # I

    .line 387
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->removeCapability(I)Landroid/net/NetworkCapabilities;

    .line 388
    const/16 v0, 0x1c

    if-ne p1, v0, :cond_c

    .line 389
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/NetworkRequest$Builder;->mShouldDeduceNotVcnManaged:Z

    .line 391
    :cond_c
    return-object p0
.end method

.method public blacklist removeForbiddenCapability(I)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .param p1, "capability"    # I
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 465
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->removeForbiddenCapability(I)Landroid/net/NetworkCapabilities;

    .line 466
    return-object p0
.end method

.method public whitelist removeTransportType(I)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .param p1, "transportType"    # I

    .line 506
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->removeTransportType(I)Landroid/net/NetworkCapabilities;

    .line 507
    return-object p0
.end method

.method public greylist-max-o setCapabilities(Landroid/net/NetworkCapabilities;)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .param p1, "nc"    # Landroid/net/NetworkCapabilities;

    .line 403
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->set(Landroid/net/NetworkCapabilities;)V

    .line 404
    return-object p0
.end method

.method public whitelist setIncludeOtherUidNetworks(Z)Landroid/net/NetworkRequest$Builder;
    .registers 4
    .param p1, "include"    # Z

    .line 666
    nop

    .line 669
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 666
    if-eqz p1, :cond_a

    .line 667
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->setUids(Ljava/util/Set;)Landroid/net/NetworkCapabilities;

    goto :goto_11

    .line 669
    :cond_a
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->setSingleUid(I)Landroid/net/NetworkCapabilities;

    .line 671
    :goto_11
    return-object p0
.end method

.method public greylist-max-o setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .param p1, "downKbps"    # I

    .line 521
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities;

    .line 522
    return-object p0
.end method

.method public greylist-max-o setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .param p1, "upKbps"    # I

    .line 514
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities;

    .line 515
    return-object p0
.end method

.method public whitelist setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkRequest$Builder;
    .registers 4
    .param p1, "networkSpecifier"    # Landroid/net/NetworkSpecifier;

    .line 578
    instance-of v0, p1, Landroid/net/MatchAllNetworkSpecifier;

    if-nez v0, :cond_d

    .line 581
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities;

    .line 584
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/NetworkRequest$Builder;->mShouldDeduceNotVcnManaged:Z

    .line 585
    return-object p0

    .line 579
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "A MatchAllNetworkSpecifier is not permitted"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setNetworkSpecifier(Ljava/lang/String;)Landroid/net/NetworkRequest$Builder;
    .registers 5
    .param p1, "networkSpecifier"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 549
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 550
    .local v0, "subId":I
    new-instance v1, Landroid/net/TelephonyNetworkSpecifier$Builder;

    invoke-direct {v1}, Landroid/net/TelephonyNetworkSpecifier$Builder;-><init>()V

    .line 551
    invoke-virtual {v1, v0}, Landroid/net/TelephonyNetworkSpecifier$Builder;->setSubscriptionId(I)Landroid/net/TelephonyNetworkSpecifier$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/TelephonyNetworkSpecifier$Builder;->build()Landroid/net/TelephonyNetworkSpecifier;

    move-result-object v1

    .line 550
    invoke-virtual {p0, v1}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkRequest$Builder;

    move-result-object v1
    :try_end_15
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_15} :catch_16

    return-object v1

    .line 552
    .end local v0    # "subId":I
    :catch_16
    move-exception v0

    .line 557
    .local v0, "nfe":Ljava/lang/NumberFormatException;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 558
    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Landroid/net/NetworkSpecifier;

    invoke-virtual {p0, v1}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    return-object v1

    .line 559
    :cond_26
    iget-object v1, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_39

    .line 560
    new-instance v1, Landroid/net/TestNetworkSpecifier;

    invoke-direct {v1, p1}, Landroid/net/TestNetworkSpecifier;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    return-object v1

    .line 562
    :cond_39
    new-instance v1, Landroid/net/EthernetNetworkSpecifier;

    invoke-direct {v1, p1}, Landroid/net/EthernetNetworkSpecifier;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    return-object v1
.end method

.method public whitelist setSignalStrength(I)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .param p1, "signalStrength"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 607
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setSignalStrength(I)Landroid/net/NetworkCapabilities;

    .line 608
    return-object p0
.end method

.method public whitelist setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkRequest$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/net/NetworkRequest$Builder;"
        }
    .end annotation

    .line 646
    .local p1, "subIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkCapabilities;

    .line 647
    return-object p0
.end method

.method public greylist-max-o setUids(Ljava/util/Set;)Landroid/net/NetworkRequest$Builder;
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
            "Landroid/net/NetworkRequest$Builder;"
        }
    .end annotation

    .line 424
    .local p1, "uids":Ljava/util/Set;, "Ljava/util/Set<Landroid/util/Range<Ljava/lang/Integer;>;>;"
    iget-object v0, p0, Landroid/net/NetworkRequest$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setUids(Ljava/util/Set;)Landroid/net/NetworkCapabilities;

    .line 425
    return-object p0
.end method
