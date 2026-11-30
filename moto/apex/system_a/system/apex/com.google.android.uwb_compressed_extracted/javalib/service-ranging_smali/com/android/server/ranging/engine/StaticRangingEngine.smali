.class public Lcom/android/server/ranging/engine/StaticRangingEngine;
.super Ljava/lang/Object;
.source "StaticRangingEngine.java"

# interfaces
.implements Lcom/android/server/ranging/engine/RangingEngine;


# instance fields
.field private final mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

.field private final mTechnologies:Ljava/util/EnumSet;

.field private final mTechnologyRanking:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$Xkp2fuaEv2BtCpJeee5q2bHs8lk(Lcom/android/server/ranging/oob/packets/Technology;)Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 54
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/Technology;->toByte()B

    move-result p0

    invoke-static {p0}, Lcom/android/server/ranging/RangingTechnology;->fromByte(B)Lcom/android/server/ranging/RangingTechnology;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$aOc662608OcjbpO8UBpUZblv4u8()Ljava/util/EnumSet;
    .registers 1

    .line 55
    const-class v0, Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    return-object v0
.end method

.method public constructor <init>(Ljava/util/Set;Landroid/ranging/oob/OobInitiatorRangingConfig;Lcom/android/server/ranging/RangingInjector;)V
    .registers 5

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/engine/StaticRangingEngine$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/server/ranging/engine/StaticRangingEngine$$ExternalSyntheticLambda2;-><init>()V

    .line 54
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/engine/StaticRangingEngine$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/server/ranging/engine/StaticRangingEngine$$ExternalSyntheticLambda3;-><init>()V

    .line 55
    invoke-static {v0}, Ljava/util/stream/Collectors;->toCollection(Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/EnumSet;

    iput-object p1, p0, Lcom/android/server/ranging/engine/StaticRangingEngine;->mTechnologies:Ljava/util/EnumSet;

    .line 56
    iput-object p2, p0, Lcom/android/server/ranging/engine/StaticRangingEngine;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 57
    invoke-virtual {p3}, Lcom/android/server/ranging/RangingInjector;->getTechnologyRanking()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/engine/StaticRangingEngine;->mTechnologyRanking:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getTechnologiesToStart()Ljava/util/EnumSet;
    .registers 4

    .line 61
    const-class v0, Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    .line 62
    iget-object v1, p0, Lcom/android/server/ranging/engine/StaticRangingEngine;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {v1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingMode()I

    move-result v1

    if-eqz v1, :cond_38

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1e

    const/4 v2, 0x2

    if-eq v1, v2, :cond_38

    const/4 v2, 0x3

    if-eq v1, v2, :cond_18

    goto :goto_37

    .line 74
    :cond_18
    iget-object p0, p0, Lcom/android/server/ranging/engine/StaticRangingEngine;->mTechnologies:Ljava/util/EnumSet;

    invoke-virtual {v0, p0}, Ljava/util/EnumSet;->addAll(Ljava/util/Collection;)Z

    return-object v0

    .line 70
    :cond_1e
    iget-object v1, p0, Lcom/android/server/ranging/engine/StaticRangingEngine;->mTechnologies:Ljava/util/EnumSet;

    iget-object v2, p0, Lcom/android/server/ranging/engine/StaticRangingEngine;->mTechnologyRanking:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->getFirst()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 71
    iget-object p0, p0, Lcom/android/server/ranging/engine/StaticRangingEngine;->mTechnologyRanking:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0, p0}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_37
    :goto_37
    return-object v0

    .line 64
    :cond_38
    iget-object v1, p0, Lcom/android/server/ranging/engine/StaticRangingEngine;->mTechnologyRanking:Ljava/util/List;

    .line 65
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/ranging/engine/StaticRangingEngine;->mTechnologies:Ljava/util/EnumSet;

    .line 66
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/ranging/engine/StaticRangingEngine$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/ranging/engine/StaticRangingEngine$$ExternalSyntheticLambda0;-><init>(Ljava/util/EnumSet;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 67
    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    .line 68
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/ranging/engine/StaticRangingEngine$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/android/server/ranging/engine/StaticRangingEngine$$ExternalSyntheticLambda1;-><init>(Ljava/util/EnumSet;)V

    invoke-virtual {p0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-object v0
.end method

.method public start(Ljava/util/Set;)V
    .registers 2

    .line 0
    return-void
.end method
