.class public Lcom/android/server/ranging/oob/OobResponderProtocol;
.super Ljava/lang/Object;
.source "OobResponderProtocol.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mLocalUwbAddress:Landroid/ranging/uwb/UwbAddress;

.field private mVersion:Lcom/android/server/ranging/oob/packets/Version;


# direct methods
.method public static synthetic $r8$lambda$0aQ9dA7NPAKh6zWE_eR0ZQfjL10(I)I
    .registers 1

    .line 137
    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 97
    const-class v0, Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/oob/OobResponderProtocol;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/ranging/RangingInjector;)V
    .registers 3

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    sget-object v0, Lcom/android/server/ranging/oob/packets/Version;->Current:Lcom/android/server/ranging/oob/packets/Version$Current;

    iput-object v0, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mVersion:Lcom/android/server/ranging/oob/packets/Version;

    .line 105
    iput-object p1, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 106
    invoke-static {}, Landroid/ranging/uwb/UwbAddress;->createRandomShortAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mLocalUwbAddress:Landroid/ranging/uwb/UwbAddress;

    return-void
.end method

.method private static uwbDeviceRole(Lcom/android/server/ranging/oob/packets/UwbDeviceRole;)I
    .registers 4

    .line 335
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/ranging/oob/OobResponderProtocol$$ExternalSyntheticTypeSwitchClass3;->switchDispatch(Ljava/lang/Object;I)I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-ne v1, v2, :cond_10

    .line 337
    check-cast p0, Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Responder;

    return v0

    .line 335
    :cond_10
    new-instance p0, Ljava/lang/RuntimeException;

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 336
    :cond_17
    check-cast p0, Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;

    return v2
.end method


# virtual methods
.method public getCapabilitiesResponse(Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;)Lcom/android/server/ranging/oob/packets/OobMessage;
    .registers 10

    .line 120
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/OobMessage;->getVersion()Lcom/android/server/ranging/oob/packets/Version;

    move-result-object v0

    instance-of v0, v0, Lcom/android/server/ranging/oob/packets/Version$Future;

    if-eqz v0, :cond_d

    .line 121
    sget-object v0, Lcom/android/server/ranging/oob/packets/Version;->Current:Lcom/android/server/ranging/oob/packets/Version$Current;

    iput-object v0, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mVersion:Lcom/android/server/ranging/oob/packets/Version;

    goto :goto_13

    .line 123
    :cond_d
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/OobMessage;->getVersion()Lcom/android/server/ranging/oob/packets/Version;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mVersion:Lcom/android/server/ranging/oob/packets/Version;

    .line 126
    :goto_13
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {v0}, Lcom/android/server/ranging/RangingInjector;->getCapabilitiesProvider()Lcom/android/server/ranging/CapabilitiesProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/ranging/CapabilitiesProvider;->getCapabilities()Landroid/ranging/RangingCapabilities;

    move-result-object v0

    .line 128
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 129
    new-instance v2, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    invoke-direct {v2}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;-><init>()V

    .line 131
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getUwbCapabilities()Landroid/ranging/uwb/UwbRangingCapabilities;

    move-result-object v3

    .line 132
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;->getRequestedTechnologies()Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/TechnologySet;->getUwb()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_c1

    if-eqz v3, :cond_c1

    .line 133
    invoke-virtual {v2, v5}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setUwb(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    .line 134
    new-instance v4, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    invoke-direct {v4}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;-><init>()V

    iget-object v6, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mLocalUwbAddress:Landroid/ranging/uwb/UwbAddress;

    .line 135
    invoke-virtual {v6}, Landroid/ranging/uwb/UwbAddress;->getAddressBytes()[B

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object v4

    .line 136
    invoke-virtual {v3}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedChannels()Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/ranging/common/RangingUtils;->bitset(Ljava/util/Collection;)I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setChannels(I)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object v4

    .line 137
    invoke-virtual {v3}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedPreambleIndexes()Ljava/util/List;

    move-result-object v6

    new-instance v7, Lcom/android/server/ranging/oob/OobResponderProtocol$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/android/server/ranging/oob/OobResponderProtocol$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v6, v7}, Lcom/android/server/ranging/common/RangingUtils;->bitset(Ljava/util/Collection;Ljava/util/function/IntUnaryOperator;)I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setPreambleIndexes(I)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object v4

    .line 138
    invoke-virtual {v3}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedConfigIds()Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/ranging/common/RangingUtils;->bitset(Ljava/util/Collection;)I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setConfigIds(I)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object v4

    .line 139
    invoke-virtual {v3}, Landroid/ranging/uwb/UwbRangingCapabilities;->getMinimumRangingInterval()Ljava/time/Duration;

    move-result-object v6

    invoke-virtual {v6}, Ljava/time/Duration;->toMillis()J

    move-result-wide v6

    long-to-int v6, v6

    int-to-short v6, v6

    invoke-virtual {v4, v6}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setMinInterval(S)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object v4

    .line 140
    invoke-virtual {v3}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedSlotDurations()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v6, Lcom/android/server/ranging/oob/OobResponderProtocol$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lcom/android/server/ranging/oob/OobResponderProtocol$$ExternalSyntheticLambda1;-><init>()V

    .line 141
    invoke-interface {v3, v6}, Ljava/util/stream/Stream;->min(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->byteValue()B

    move-result v3

    .line 140
    invoke-virtual {v4, v3}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setMinSlotDuration(B)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object v3

    sget-object v4, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Initiator:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;

    .line 142
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;->toByte()B

    move-result v4

    invoke-static {v4}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v4

    sget-object v6, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Responder:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Responder;

    .line 143
    invoke-virtual {v6}, Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Responder;->toByte()B

    move-result v6

    invoke-static {v6}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v6

    or-int/2addr v4, v6

    int-to-byte v4, v4

    .line 142
    invoke-virtual {v3, v4}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setRoles(B)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object v3

    .line 144
    invoke-virtual {v3}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->build()Lcom/android/server/ranging/oob/packets/UwbCapabilities;

    move-result-object v3

    .line 134
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    :cond_c1
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getCsCapabilities()Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    move-result-object v3

    .line 148
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;->getRequestedTechnologies()Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/TechnologySet;->getBleCs()Z

    move-result v4

    if-eqz v4, :cond_fd

    if-eqz v3, :cond_fd

    .line 149
    invoke-virtual {v2, v5}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setBleCs(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    .line 150
    new-instance v4, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;

    invoke-direct {v4}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;-><init>()V

    .line 152
    invoke-virtual {v3}, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->getBluetoothAddress()Ljava/lang/String;

    move-result-object v6

    .line 151
    invoke-static {v6}, Lcom/android/server/ranging/common/RangingUtils;->privateAddressIfUserBuild(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/ranging/common/RangingUtils;->macAddressToBytes(Ljava/lang/String;)[B

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;

    move-result-object v4

    .line 153
    invoke-virtual {v3}, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->getSupportedSecurityLevels()Ljava/util/Set;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/ranging/common/RangingUtils;->bitset(Ljava/util/Collection;)I

    move-result v3

    int-to-byte v3, v3

    invoke-virtual {v4, v3}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;->setSecurityLevels(B)Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;

    move-result-object v3

    .line 154
    invoke-virtual {v3}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;->build()Lcom/android/server/ranging/oob/packets/BleCsCapabilities;

    move-result-object v3

    .line 150
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    :cond_fd
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getRttRangingCapabilities()Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    move-result-object v3

    .line 158
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;->getRequestedTechnologies()Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/TechnologySet;->getWifiNanRtt()Z

    move-result v4

    if-eqz v4, :cond_150

    if-eqz v3, :cond_150

    .line 159
    invoke-virtual {v2, v5}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setWifiNanRtt(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    .line 160
    iget-object v4, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mVersion:Lcom/android/server/ranging/oob/packets/Version;

    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/Version;->toByte()B

    move-result v4

    const/4 v6, 0x2

    if-gt v4, v6, :cond_144

    .line 161
    new-instance v4, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    invoke-direct {v4}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;-><init>()V

    .line 162
    invoke-virtual {v3}, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->hasPeriodicRangingHardwareFeature()Z

    move-result v6

    invoke-virtual {v4, v6}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->setPeriodic(Z)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    move-result-object v4

    .line 164
    invoke-virtual {v3}, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->getMaxSupportedBandwidth()I

    move-result v6

    int-to-byte v6, v6

    .line 163
    invoke-static {v6}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->setBandwidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    move-result-object v4

    .line 165
    invoke-virtual {v3}, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->getMaxSupportedRxChain()I

    move-result v3

    int-to-byte v3, v3

    invoke-virtual {v4, v3}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->setNumRxChains(B)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    move-result-object v3

    .line 166
    invoke-virtual {v3}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;

    move-result-object v3

    .line 161
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_150

    .line 169
    :cond_144
    new-instance v3, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;

    invoke-direct {v3}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;-><init>()V

    invoke-virtual {v3}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    :cond_150
    :goto_150
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getBleRssiCapabilities()Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    move-result-object v3

    .line 174
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;->getRequestedTechnologies()Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/TechnologySet;->getBleRssi()Z

    move-result v4

    if-eqz v4, :cond_17f

    if-eqz v3, :cond_17f

    .line 175
    invoke-virtual {v2, v5}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setBleRssi(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    .line 176
    new-instance v4, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;

    invoke-direct {v4}, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;-><init>()V

    .line 178
    invoke-virtual {v3}, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;->getBluetoothAddress()Ljava/lang/String;

    move-result-object v3

    .line 177
    invoke-static {v3}, Lcom/android/server/ranging/common/RangingUtils;->privateAddressIfUserBuild(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/ranging/common/RangingUtils;->macAddressToBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;

    move-result-object v3

    .line 179
    invoke-virtual {v3}, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities$Builder;->build()Lcom/android/server/ranging/oob/packets/BleRssiCapabilities;

    move-result-object v3

    .line 176
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 182
    :cond_17f
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getWifiPdRangingCapabilities()Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    move-result-object v0

    .line 183
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;->getRequestedTechnologies()Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->getWifiPd()Z

    move-result p1

    const/4 v3, 0x0

    if-eqz p1, :cond_2ae

    if-eqz v0, :cond_2ae

    .line 184
    invoke-virtual {v2, v5}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setWifiPd(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    .line 186
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getSupportedDiscoveryChannelFrequenciesMhz()Ljava/util/Set;

    move-result-object p1

    .line 187
    new-instance v4, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    invoke-direct {v4}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;-><init>()V

    .line 190
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getSupportedPasnModes()Ljava/util/Set;

    move-result-object v6

    .line 191
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 190
    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    .line 189
    invoke-virtual {v4, v6}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setUnauthenticatedPasnSupport(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object v4

    .line 193
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getSupportedPasnModes()Ljava/util/Set;

    move-result-object v6

    .line 194
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 193
    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    .line 192
    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setAuthenticatedPasnSupport(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object v4

    .line 196
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getProximityDetectionMacAddress()Landroid/net/MacAddress;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v5

    .line 195
    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object v4

    .line 197
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->is80211mcSupported()Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setFeature11mc(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object v4

    .line 198
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->is80211azNtbSupported()Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setFeature11az(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object v4

    .line 200
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->get80211mcMinRangingInterval()Ljava/time/Duration;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/Duration;->toMillis()J

    move-result-wide v5

    long-to-int v5, v5

    int-to-short v5, v5

    .line 199
    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setMinInterval11mc(S)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object v4

    .line 202
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->get80211azNtbMinRangingInterval()Ljava/time/Duration;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/Duration;->toMillis()J

    move-result-wide v5

    long-to-int v5, v5

    int-to-short v5, v5

    .line 201
    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setMinInterval11az(S)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object v4

    .line 204
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getMaxPreamble()I

    move-result v5

    int-to-byte v5, v5

    invoke-static {v5}, Lcom/android/server/ranging/oob/packets/PreambleType;->fromByte(B)Lcom/android/server/ranging/oob/packets/PreambleType;

    move-result-object v5

    .line 203
    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setMaxPreamble(Lcom/android/server/ranging/oob/packets/PreambleType;)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object v4

    .line 207
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getMaxChannelWidth()I

    move-result v0

    int-to-byte v0, v0

    .line 206
    invoke-static {v0}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    move-result-object v0

    .line 205
    invoke-virtual {v4, v0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setMaxChannelWidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object v0

    new-instance v4, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    invoke-direct {v4}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;-><init>()V

    const/16 v5, 0x96c

    .line 210
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel1(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object v4

    const/16 v5, 0x99e

    .line 211
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel11(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object v4

    const/16 v5, 0x143c

    .line 212
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel36(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object v4

    const/16 v5, 0x1450

    .line 213
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel40(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object v4

    const/16 v5, 0x1464

    .line 214
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel44(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object v4

    const/16 v5, 0x1478

    .line 215
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel48(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object v4

    const/16 v5, 0x1685

    .line 216
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel153(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object v4

    const/16 v5, 0x1699

    .line 217
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel157(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object v4

    const/16 v5, 0x16ad

    .line 218
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel161(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object v4

    const/16 v5, 0x16c1

    .line 219
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {v4, p1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel165(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    move-result-object p1

    .line 220
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->build()Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    move-result-object p1

    .line 208
    invoke-virtual {v0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setChannels(Lcom/android/server/ranging/oob/packets/DiscoveryChannels;)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p1

    .line 221
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;

    move-result-object p1

    .line 187
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 224
    :cond_2ae
    iget-object p1, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mVersion:Lcom/android/server/ranging/oob/packets/Version;

    sget-object v0, Lcom/android/server/ranging/oob/packets/Version;->V1:Lcom/android/server/ranging/oob/packets/Version$V1;

    if-ne p1, v0, :cond_2d2

    .line 225
    new-instance p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;-><init>()V

    .line 226
    invoke-virtual {v2}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->build()Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->setSupportedTechnologies(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;

    move-result-object p0

    new-array p1, v3, [Lcom/android/server/ranging/oob/packets/Capabilities;

    .line 227
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->setCapabilities([Lcom/android/server/ranging/oob/packets/Capabilities;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;

    move-result-object p0

    .line 228
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->build()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;

    move-result-object p0

    return-object p0

    .line 230
    :cond_2d2
    new-instance p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    invoke-direct {p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;-><init>()V

    iget-object v0, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mVersion:Lcom/android/server/ranging/oob/packets/Version;

    .line 231
    invoke-virtual {p1, v0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->setVersion(Lcom/android/server/ranging/oob/packets/Version;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p1

    check-cast p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    .line 232
    invoke-virtual {v2}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->build()Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->setSupportedTechnologies(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    move-result-object p1

    new-array v0, v3, [Lcom/android/server/ranging/oob/packets/Capabilities;

    .line 233
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-virtual {p1, v0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->setCapabilities([Lcom/android/server/ranging/oob/packets/Capabilities;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    move-result-object p1

    sget-object v0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;->MakeBeforeBreak:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$MakeBeforeBreak;

    .line 234
    invoke-virtual {p1, v0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->setSupportedTransitioning(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 235
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getDeviceType()Lcom/android/server/ranging/oob/packets/DeviceType;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->setDeviceType(Lcom/android/server/ranging/oob/packets/DeviceType;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    move-result-object p0

    .line 236
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->build()Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;

    move-result-object p0

    return-object p0
.end method

.method public getConfigurations(Landroid/ranging/oob/OobHandle;Lcom/android/server/ranging/oob/packets/ConfigurationRequest;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 14

    .line 246
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->builder()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    move-result-object v0

    .line 248
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->getConfigs()[Lcom/android/server/ranging/oob/packets/Configuration;

    move-result-object p2

    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_b
    if-ge v3, v1, :cond_219

    aget-object v4, p2, v3

    .line 249
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4, v2}, Lcom/android/server/ranging/oob/OobResponderProtocol$$ExternalSyntheticTypeSwitchClass2;->switchDispatch(Ljava/lang/Object;I)I

    move-result v5

    packed-switch v5, :pswitch_data_21e

    .line 327
    sget-object v4, Lcom/android/server/ranging/oob/OobResponderProtocol;->TAG:Ljava/lang/String;

    const-string v5, "Received unhandled configuration"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_215

    .line 308
    :pswitch_22
    check-cast v4, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;

    new-instance v5, Lcom/android/server/ranging/wifipd/WifiPdConfig;

    new-instance v6, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    .line 312
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->getPeerAddress()[B

    move-result-object v7

    invoke-static {v7}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;-><init>(Landroid/net/MacAddress;)V

    .line 314
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->getRangingInterval()S

    move-result v7

    .line 313
    invoke-static {v7}, Landroid/ranging/wifi/pd/WifiPdConstants;->getUpdateRateFromMs(I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setRangingUpdateRate(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v6

    .line 315
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->getPreamble()Lcom/android/server/ranging/oob/packets/PreambleType;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/ranging/oob/packets/PreambleType;->toByte()B

    move-result v7

    invoke-virtual {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setPreambleType(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v6

    .line 316
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->getChannelWidth()Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->toByte()B

    move-result v7

    invoke-virtual {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setChannelWidth(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v6

    .line 319
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->getChannel()B

    move-result v7

    .line 318
    invoke-static {v7}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->convertChannelToFrequency(I)I

    move-result v7

    .line 317
    invoke-virtual {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setDiscoveryChannelFrequencyMhz(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v6

    .line 320
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->getDeviceIk()[B

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setDeviceIk([B)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v6

    new-instance v7, Ljava/lang/String;

    .line 322
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->getPassword()[B

    move-result-object v4

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v4, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 321
    invoke-virtual {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setPassword(Ljava/lang/String;)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v4

    .line 324
    invoke-virtual {v4}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->build()Landroid/ranging/wifi/pd/WifiPdRangingParams;

    move-result-object v4

    new-instance v6, Landroid/ranging/SessionConfig$Builder;

    invoke-direct {v6}, Landroid/ranging/SessionConfig$Builder;-><init>()V

    .line 325
    invoke-virtual {v6}, Landroid/ranging/SessionConfig$Builder;->build()Landroid/ranging/SessionConfig;

    move-result-object v6

    .line 326
    invoke-virtual {p1}, Landroid/ranging/oob/OobHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v7

    invoke-direct {v5, v2, v4, v6, v7}, Lcom/android/server/ranging/wifipd/WifiPdConfig;-><init>(ILandroid/ranging/wifi/pd/WifiPdRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V

    .line 308
    invoke-virtual {v0, v5}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    goto/16 :goto_215

    .line 293
    :pswitch_93
    check-cast v4, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;

    new-instance v5, Lcom/android/server/ranging/wifipd/WifiPdConfig;

    new-instance v6, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    .line 297
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->getPeerAddress()[B

    move-result-object v7

    invoke-static {v7}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;-><init>(Landroid/net/MacAddress;)V

    .line 299
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->getRangingInterval()S

    move-result v7

    .line 298
    invoke-static {v7}, Landroid/ranging/wifi/pd/WifiPdConstants;->getUpdateRateFromMs(I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setRangingUpdateRate(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v6

    .line 300
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->getPreamble()Lcom/android/server/ranging/oob/packets/PreambleType;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/ranging/oob/packets/PreambleType;->toByte()B

    move-result v7

    invoke-virtual {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setPreambleType(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v6

    .line 301
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->getChannelWidth()Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->toByte()B

    move-result v7

    invoke-virtual {v6, v7}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setChannelWidth(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v6

    .line 304
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->getChannel()B

    move-result v4

    .line 303
    invoke-static {v4}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->convertChannelToFrequency(I)I

    move-result v4

    .line 302
    invoke-virtual {v6, v4}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setDiscoveryChannelFrequencyMhz(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v4

    .line 305
    invoke-virtual {v4}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->build()Landroid/ranging/wifi/pd/WifiPdRangingParams;

    move-result-object v4

    new-instance v6, Landroid/ranging/SessionConfig$Builder;

    invoke-direct {v6}, Landroid/ranging/SessionConfig$Builder;-><init>()V

    .line 306
    invoke-virtual {v6}, Landroid/ranging/SessionConfig$Builder;->build()Landroid/ranging/SessionConfig;

    move-result-object v6

    .line 307
    invoke-virtual {p1}, Landroid/ranging/oob/OobHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v7

    invoke-direct {v5, v2, v4, v6, v7}, Lcom/android/server/ranging/wifipd/WifiPdConfig;-><init>(ILandroid/ranging/wifi/pd/WifiPdRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V

    .line 293
    invoke-virtual {v0, v5}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    goto/16 :goto_215

    .line 284
    :pswitch_ed
    check-cast v4, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3;

    new-instance v5, Lcom/android/server/ranging/rtt/RttConfig;

    .line 286
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3;->getDeviceRole()Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/ranging/oob/packets/WifiDeviceRole;->toByte()B

    move-result v6

    invoke-static {v6}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v6

    new-instance v7, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;

    new-instance v8, Ljava/lang/String;

    .line 288
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3;->getServiceName()[B

    move-result-object v9

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v9, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v7, v8}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;-><init>(Ljava/lang/String;)V

    .line 289
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3;->getPeriodic()Z

    move-result v4

    invoke-virtual {v7, v4}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->setPeriodicRangingHwFeatureEnabled(Z)Landroid/ranging/wifi/rtt/RttRangingParams$Builder;

    move-result-object v4

    .line 290
    invoke-virtual {v4}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->build()Landroid/ranging/wifi/rtt/RttRangingParams;

    move-result-object v4

    new-instance v7, Landroid/ranging/SessionConfig$Builder;

    invoke-direct {v7}, Landroid/ranging/SessionConfig$Builder;-><init>()V

    .line 291
    invoke-virtual {v7}, Landroid/ranging/SessionConfig$Builder;->build()Landroid/ranging/SessionConfig;

    move-result-object v7

    .line 292
    invoke-virtual {p1}, Landroid/ranging/oob/OobHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v8

    invoke-direct {v5, v6, v4, v7, v8}, Lcom/android/server/ranging/rtt/RttConfig;-><init>(ILandroid/ranging/wifi/rtt/RttRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V

    .line 284
    invoke-virtual {v0, v5}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    goto/16 :goto_215

    .line 276
    :pswitch_12e
    check-cast v4, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;

    new-instance v5, Lcom/android/server/ranging/rtt/RttConfig;

    .line 277
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->getDeviceRole()Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/ranging/oob/packets/WifiDeviceRole;->toByte()B

    move-result v6

    invoke-static {v6}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v6

    new-instance v7, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;

    new-instance v8, Ljava/lang/String;

    .line 279
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->getServiceName()[B

    move-result-object v9

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v9, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v7, v8}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;-><init>(Ljava/lang/String;)V

    .line 280
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->getPeriodic()Z

    move-result v4

    invoke-virtual {v7, v4}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->setPeriodicRangingHwFeatureEnabled(Z)Landroid/ranging/wifi/rtt/RttRangingParams$Builder;

    move-result-object v4

    .line 281
    invoke-virtual {v4}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->build()Landroid/ranging/wifi/rtt/RttRangingParams;

    move-result-object v4

    new-instance v7, Landroid/ranging/SessionConfig$Builder;

    invoke-direct {v7}, Landroid/ranging/SessionConfig$Builder;-><init>()V

    .line 282
    invoke-virtual {v7}, Landroid/ranging/SessionConfig$Builder;->build()Landroid/ranging/SessionConfig;

    move-result-object v7

    .line 283
    invoke-virtual {p1}, Landroid/ranging/oob/OobHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v8

    invoke-direct {v5, v6, v4, v7, v8}, Lcom/android/server/ranging/rtt/RttConfig;-><init>(ILandroid/ranging/wifi/rtt/RttRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V

    .line 276
    invoke-virtual {v0, v5}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    goto/16 :goto_215

    .line 273
    :pswitch_16f
    check-cast v4, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;

    goto/16 :goto_215

    .line 270
    :pswitch_173
    check-cast v4, Lcom/android/server/ranging/oob/packets/BleCsConfiguration;

    goto/16 :goto_215

    .line 250
    :pswitch_177
    check-cast v4, Lcom/android/server/ranging/oob/packets/UwbConfiguration;

    new-instance v5, Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    new-instance v6, Landroid/ranging/uwb/UwbRangingParams$Builder;

    .line 252
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getSessionId()I

    move-result v7

    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getConfigId()B

    move-result v8

    invoke-static {v8}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v8

    iget-object v9, p0, Lcom/android/server/ranging/oob/OobResponderProtocol;->mLocalUwbAddress:Landroid/ranging/uwb/UwbAddress;

    .line 253
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getAddress()[B

    move-result-object v10

    invoke-static {v10}, Landroid/ranging/uwb/UwbAddress;->fromBytes([B)Landroid/ranging/uwb/UwbAddress;

    move-result-object v10

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/ranging/uwb/UwbRangingParams$Builder;-><init>(IILandroid/ranging/uwb/UwbAddress;Landroid/ranging/uwb/UwbAddress;)V

    .line 254
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getSessionKey()[B

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/ranging/uwb/UwbRangingParams$Builder;->setSessionKeyInfo([B)Landroid/ranging/uwb/UwbRangingParams$Builder;

    move-result-object v6

    new-instance v7, Landroid/ranging/uwb/UwbComplexChannel$Builder;

    invoke-direct {v7}, Landroid/ranging/uwb/UwbComplexChannel$Builder;-><init>()V

    .line 256
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getChannel()B

    move-result v8

    invoke-static {v8}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->setChannel(I)Landroid/ranging/uwb/UwbComplexChannel$Builder;

    move-result-object v7

    .line 258
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getPreambleIndex()B

    move-result v8

    invoke-static {v8}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v8

    .line 257
    invoke-virtual {v7, v8}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->setPreambleIndex(I)Landroid/ranging/uwb/UwbComplexChannel$Builder;

    move-result-object v7

    .line 259
    invoke-virtual {v7}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->build()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v7

    .line 255
    invoke-virtual {v6, v7}, Landroid/ranging/uwb/UwbRangingParams$Builder;->setComplexChannel(Landroid/ranging/uwb/UwbComplexChannel;)Landroid/ranging/uwb/UwbRangingParams$Builder;

    move-result-object v6

    .line 261
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getInterval()S

    move-result v7

    invoke-static {v7}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v7

    .line 262
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getConfigId()B

    move-result v8

    invoke-static {v8}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v8

    .line 260
    invoke-static {v7, v8}, Lcom/android/server/ranging/common/ConfigurationUtils;->getUpdateRateFromIntervalMs(II)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/ranging/uwb/UwbRangingParams$Builder;->setRangingUpdateRate(I)Landroid/ranging/uwb/UwbRangingParams$Builder;

    move-result-object v6

    .line 263
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getSlotDuration()B

    move-result v7

    invoke-static {v7}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/ranging/uwb/UwbRangingParams$Builder;->setSlotDuration(I)Landroid/ranging/uwb/UwbRangingParams$Builder;

    move-result-object v6

    .line 264
    invoke-virtual {v6}, Landroid/ranging/uwb/UwbRangingParams$Builder;->build()Landroid/ranging/uwb/UwbRangingParams;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;-><init>(Landroid/ranging/uwb/UwbRangingParams;)V

    .line 266
    invoke-virtual {p1}, Landroid/ranging/oob/OobHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v6

    .line 267
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getAddress()[B

    move-result-object v7

    invoke-static {v7}, Landroid/ranging/uwb/UwbAddress;->fromBytes([B)Landroid/ranging/uwb/UwbAddress;

    move-result-object v7

    .line 265
    invoke-static {v6, v7}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->of(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->setPeerAddresses(Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;)Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    move-result-object v5

    .line 268
    invoke-virtual {v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->getDeviceRole()Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/ranging/oob/OobResponderProtocol;->uwbDeviceRole(Lcom/android/server/ranging/oob/packets/UwbDeviceRole;)I

    move-result v4

    invoke-virtual {v5, v4}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->setDeviceRole(I)Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    move-result-object v4

    .line 269
    invoke-virtual {v4}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->build()Lcom/android/server/ranging/uwb/UwbConfig;

    move-result-object v4

    .line 250
    invoke-virtual {v0, v4}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;

    :goto_215
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_b

    .line 331
    :cond_219
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet$Builder;->build()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0

    :pswitch_data_21e
    .packed-switch 0x0
        :pswitch_177
        :pswitch_173
        :pswitch_16f
        :pswitch_12e
        :pswitch_ed
        :pswitch_93
        :pswitch_22
    .end packed-switch
.end method
