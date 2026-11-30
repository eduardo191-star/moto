.class public Lcom/android/server/ranging/oob/OobInitiatorProtocol;
.super Ljava/lang/Object;
.source "OobInitiatorProtocol.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "OobInitiatorProtocol"


# instance fields
.field private final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mPeerTypes:Ljava/util/Map;

.field private final mPeerVersions:Ljava/util/Map;


# direct methods
.method public static synthetic $r8$lambda$xdonNdrnvH7wXS3TTKq86uYOHZo(Lcom/android/server/ranging/oob/packets/Configuration;)Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 122
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->getTechnology()Lcom/android/server/ranging/oob/packets/Technology;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/Technology;->toByte()B

    move-result p0

    invoke-static {p0}, Lcom/android/server/ranging/RangingTechnology;->fromByte(B)Lcom/android/server/ranging/RangingTechnology;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/ranging/RangingInjector;)V
    .registers 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 56
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->mPeerVersions:Ljava/util/Map;

    .line 57
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->mPeerTypes:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getCapabilitiesFromResponse(Landroid/ranging/RangingDevice;[B)Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;
    .registers 13

    .line 76
    invoke-static {p2}, Lcom/android/server/ranging/oob/packets/OobMessage;->fromBytes([B)Lcom/android/server/ranging/oob/packets/OobMessage;

    move-result-object p2

    .line 77
    sget-object v0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/android/server/ranging/oob/OobInitiatorProtocol$$ExternalSyntheticTypeSwitchClass1;->switchDispatch(Ljava/lang/Object;I)I

    move-result v1

    if-eqz v1, :cond_40

    const/4 v2, 0x1

    if-ne v1, v2, :cond_39

    .line 87
    move-object v1, p2

    check-cast v1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;

    .line 88
    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->getCapabilities()[Lcom/android/server/ranging/oob/packets/Capabilities;

    move-result-object v2

    .line 89
    iget-object v3, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->mPeerTypes:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->getDeviceType()Lcom/android/server/ranging/oob/packets/DeviceType;

    move-result-object v4

    invoke-interface {v3, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->getSupportedTransitioning()Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    move-result-object v1

    goto :goto_4f

    .line 92
    :cond_39
    const-string p0, "Expected CapabilitiesResponse but got "

    invoke-static {p0, p2}, Lcom/android/server/ranging/RangingInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0

    .line 82
    :cond_40
    move-object v1, p2

    check-cast v1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;

    .line 83
    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->getCapabilities()[Lcom/android/server/ranging/oob/packets/Capabilities;

    move-result-object v2

    .line 84
    iget-object v1, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->mPeerTypes:Ljava/util/Map;

    sget-object v3, Lcom/android/server/ranging/oob/packets/DeviceType;->Unknown:Lcom/android/server/ranging/oob/packets/DeviceType$Unknown;

    invoke-interface {v1, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    .line 96
    :goto_4f
    new-instance v3, Ljava/util/HashMap;

    array-length v4, v2

    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(I)V

    .line 97
    array-length v4, v2

    :goto_56
    if-ge v0, v4, :cond_cf

    aget-object v5, v2, v0

    .line 98
    iget-object v6, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 99
    invoke-virtual {v6}, Lcom/android/server/ranging/RangingInjector;->getCapabilitiesProvider()Lcom/android/server/ranging/CapabilitiesProvider;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/ranging/CapabilitiesProvider;->getCapabilities()Landroid/ranging/RangingCapabilities;

    move-result-object v6

    invoke-virtual {v6}, Landroid/ranging/RangingCapabilities;->getTechnologyAvailability()Ljava/util/Map;

    move-result-object v6

    .line 100
    invoke-virtual {v5}, Lcom/android/server/ranging/oob/packets/Capabilities;->getTechnology()Lcom/android/server/ranging/oob/packets/Technology;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/ranging/oob/packets/Technology;->toByte()B

    move-result v7

    invoke-static {v7}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x3

    if-eq v6, v7, :cond_ad

    .line 102
    sget-object v7, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Skipping "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/android/server/ranging/oob/packets/Capabilities;->getTechnology()Lcom/android/server/ranging/oob/packets/Technology;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " supported by "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " because its availability is "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cc

    .line 107
    :cond_ad
    instance-of v6, v5, Lcom/android/server/ranging/oob/packets/UnknownCapabilities;

    if-eqz v6, :cond_c5

    .line 108
    sget-object v6, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Capabilities response with unknown capabilities "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cc

    .line 110
    :cond_c5
    invoke-virtual {v5}, Lcom/android/server/ranging/oob/packets/Capabilities;->getTechnology()Lcom/android/server/ranging/oob/packets/Technology;

    move-result-object v6

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_cc
    add-int/lit8 v0, v0, 0x1

    goto :goto_56

    .line 114
    :cond_cf
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->mPeerVersions:Ljava/util/Map;

    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/OobMessage;->getVersion()Lcom/android/server/ranging/oob/packets/Version;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    new-instance p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;

    invoke-direct {p0, v1, v3}, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;-><init>(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;Ljava/util/Map;)V

    return-object p0
.end method

.method public getCapabilitiesRequest(Ljava/util/Set;)[B
    .registers 4

    .line 61
    sget-object p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Requesting technologies "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " based on local capabilities"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    new-instance p0, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;-><init>()V

    sget-object v0, Lcom/android/server/ranging/oob/packets/Version;->Current:Lcom/android/server/ranging/oob/packets/Version$Current;

    .line 64
    invoke-virtual {p0, v0}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;->setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;

    .line 65
    invoke-static {p1}, Lcom/android/server/ranging/common/RangingUtils;->technologyBitset(Ljava/util/Collection;)Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;->setRequestedTechnologies(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;

    move-result-object p0

    .line 66
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest$Builder;->build()Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;

    move-result-object p0

    .line 67
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;->toBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public getConfigurationRequest(Landroid/ranging/RangingDevice;Ljava/util/Set;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest;
    .registers 5

    .line 121
    invoke-interface {p2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/oob/OobInitiatorProtocol$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/ranging/oob/OobInitiatorProtocol$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 122
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    .line 121
    invoke-static {v0}, Lcom/android/server/ranging/common/RangingUtils;->technologyBitset(Ljava/util/Collection;)Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v0

    .line 123
    new-instance v1, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    invoke-direct {v1}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;-><init>()V

    iget-object p0, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->mPeerVersions:Ljava/util/Map;

    .line 124
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/Version;

    invoke-virtual {v1, p0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    .line 125
    invoke-virtual {p0, v0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->setTechnologiesToConfigure(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    move-result-object p0

    .line 126
    invoke-virtual {p0, v0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->setTechnologiesToStart(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Lcom/android/server/ranging/oob/packets/Configuration;

    .line 127
    invoke-interface {p2, p1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/server/ranging/oob/packets/Configuration;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->setConfigs([Lcom/android/server/ranging/oob/packets/Configuration;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    move-result-object p0

    .line 128
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->build()Lcom/android/server/ranging/oob/packets/ConfigurationRequest;

    move-result-object p0

    return-object p0
.end method

.method public getPeerType(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/DeviceType;
    .registers 2

    .line 140
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->mPeerTypes:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/DeviceType;

    return-object p0
.end method

.method public getStopRequest(Landroid/ranging/RangingDevice;Ljava/util/Set;)[B
    .registers 4

    .line 132
    new-instance v0, Lcom/android/server/ranging/oob/packets/StopRequest$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/StopRequest$Builder;-><init>()V

    iget-object p0, p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->mPeerVersions:Ljava/util/Map;

    .line 133
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/Version;

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/StopRequest$Builder;->setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/StopRequest$Builder;

    .line 134
    invoke-static {p2}, Lcom/android/server/ranging/common/RangingUtils;->technologyBitset(Ljava/util/Collection;)Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/packets/StopRequest$Builder;->setTechnologiesToStop(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/StopRequest$Builder;

    move-result-object p0

    .line 135
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/StopRequest$Builder;->build()Lcom/android/server/ranging/oob/packets/StopRequest;

    move-result-object p0

    .line 136
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/StopRequest;->toBytes()[B

    move-result-object p0

    return-object p0
.end method
