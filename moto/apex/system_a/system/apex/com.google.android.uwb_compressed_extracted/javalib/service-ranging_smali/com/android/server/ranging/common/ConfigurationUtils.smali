.class public abstract Lcom/android/server/ranging/common/ConfigurationUtils;
.super Ljava/lang/Object;
.source "ConfigurationUtils.java"


# direct methods
.method private static extractMulticastTechnologies(Ljava/util/Collection;Landroid/ranging/SessionConfig;I)Ljava/util/Set;
    .registers 8

    .line 102
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 105
    invoke-static {p0}, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;->groupUwbPeersByParams(Ljava/util/Collection;)Ljava/util/Map;

    move-result-object p0

    .line 109
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;

    .line 110
    new-instance v3, Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    invoke-static {v2}, Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;->-$$Nest$fgetmParams(Lcom/android/server/ranging/common/ConfigurationUtils$PeerIgnoringParamsHasher;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/ranging/uwb/UwbRangingParams;

    invoke-direct {v3, v4}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;-><init>(Landroid/ranging/uwb/UwbRangingParams;)V

    .line 111
    invoke-virtual {v3, p2}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->setDeviceRole(I)Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    move-result-object v3

    .line 112
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->copyOf(Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->setPeerAddresses(Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;)Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    move-result-object v2

    .line 113
    invoke-virtual {v2, p1}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->setSessionConfig(Landroid/ranging/SessionConfig;)Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    move-result-object v2

    .line 114
    invoke-virtual {v2}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->build()Lcom/android/server/ranging/uwb/UwbConfig;

    move-result-object v2

    .line 110
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_46
    return-object v0
.end method

.method private static extractUnicastTechnologies(Ljava/util/Collection;Landroid/ranging/SessionConfig;I)Ljava/util/Set;
    .registers 12

    .line 124
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 126
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/ranging/raw/RawRangingDevice;

    .line 127
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v2

    if-nez v2, :cond_1c

    goto :goto_9

    .line 129
    :cond_1c
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRttRangingParams()Landroid/ranging/wifi/rtt/RttRangingParams;

    move-result-object v2

    if-eqz v2, :cond_32

    .line 130
    new-instance v2, Lcom/android/server/ranging/rtt/RttConfig;

    .line 131
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRttRangingParams()Landroid/ranging/wifi/rtt/RttRangingParams;

    move-result-object v3

    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v4

    invoke-direct {v2, p2, v3, p1, v4}, Lcom/android/server/ranging/rtt/RttConfig;-><init>(ILandroid/ranging/wifi/rtt/RttRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V

    .line 130
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 133
    :cond_32
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getBleRssiRangingParams()Landroid/ranging/ble/rssi/BleRssiRangingParams;

    move-result-object v2

    if-eqz v2, :cond_4c

    .line 134
    new-instance v3, Lcom/android/server/ranging/blerssi/BleRssiConfig;

    .line 135
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getBleRssiRangingParams()Landroid/ranging/ble/rssi/BleRssiRangingParams;

    move-result-object v5

    .line 136
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v7

    const/4 v8, 0x0

    move-object v6, p1

    move v4, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/server/ranging/blerssi/BleRssiConfig;-><init>(ILandroid/ranging/ble/rssi/BleRssiRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;Landroid/bluetooth/BluetoothDevice;)V

    .line 134
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4e

    :cond_4c
    move-object v6, p1

    move v4, p2

    .line 139
    :goto_4e
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getCsRangingParams()Landroid/ranging/ble/cs/BleCsRangingParams;

    move-result-object p1

    if-eqz p1, :cond_68

    const/4 p1, 0x1

    if-ne v4, p1, :cond_68

    .line 140
    new-instance p1, Lcom/android/server/ranging/cs/CsConfig;

    .line 141
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getCsRangingParams()Landroid/ranging/ble/cs/BleCsRangingParams;

    move-result-object p2

    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {p1, p2, v6, v2, v3}, Lcom/android/server/ranging/cs/CsConfig;-><init>(Landroid/ranging/ble/cs/BleCsRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;Landroid/bluetooth/BluetoothDevice;)V

    .line 140
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 144
    :cond_68
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRttStationRangingParams()Landroid/ranging/wifi/rtt/RttStationRangingParams;

    move-result-object p1

    if-eqz p1, :cond_7e

    .line 145
    new-instance p1, Lcom/android/server/ranging/rtt/RttConfig;

    .line 146
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRttStationRangingParams()Landroid/ranging/wifi/rtt/RttStationRangingParams;

    move-result-object p2

    .line 147
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v2

    invoke-direct {p1, v4, p2, v6, v2}, Lcom/android/server/ranging/rtt/RttConfig;-><init>(ILandroid/ranging/wifi/rtt/RttStationRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V

    .line 145
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 149
    :cond_7e
    const-string p1, "rangingStackUpdates26Q2"

    invoke-static {p1}, Lcom/android/server/ranging/RangingInjector;->isFlagEnabled(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9c

    .line 150
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getWifiPdRangingParams()Landroid/ranging/wifi/pd/WifiPdRangingParams;

    move-result-object p1

    if-eqz p1, :cond_9c

    .line 152
    new-instance p1, Lcom/android/server/ranging/wifipd/WifiPdConfig;

    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getWifiPdRangingParams()Landroid/ranging/wifi/pd/WifiPdRangingParams;

    move-result-object p2

    .line 153
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v1

    invoke-direct {p1, v4, p2, v6, v1}, Lcom/android/server/ranging/wifipd/WifiPdConfig;-><init>(ILandroid/ranging/wifi/pd/WifiPdRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V

    .line 152
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_9c
    move p2, v4

    move-object p1, v6

    goto/16 :goto_9

    :cond_a0
    return-object v0
.end method

.method public static getUpdateRateFromDurationRange(Landroid/util/Range;Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)Ljava/util/Optional;
    .registers 7

    const/4 v0, 0x1

    .line 176
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x3

    .line 169
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 165
    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/time/Duration;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/time/Duration;

    invoke-virtual {v2, v4}, Ljava/time/Duration;->compareTo(Ljava/time/Duration;)I

    move-result v2

    if-lez v2, :cond_26

    .line 167
    invoke-static {v3}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 169
    :cond_26
    invoke-virtual {p0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/time/Duration;

    invoke-virtual {p1, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/time/Duration;

    invoke-virtual {v2, v4}, Ljava/time/Duration;->compareTo(Ljava/time/Duration;)I

    move-result v2

    if-gez v2, :cond_3d

    .line 171
    invoke-static {v1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 174
    :cond_3d
    invoke-virtual {p1, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/time/Duration;

    invoke-virtual {p0, v2}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 175
    invoke-static {v1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 176
    :cond_4e
    invoke-virtual {p1, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/time/Duration;

    invoke-virtual {p0, v1}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result v1

    if-eqz v1, :cond_5f

    .line 177
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 178
    :cond_5f
    invoke-virtual {p1, v3}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/time/Duration;

    invoke-virtual {p0, p1}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result p0

    if-eqz p0, :cond_70

    .line 179
    invoke-static {v3}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 181
    :cond_70
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method public static getUpdateRateFromIntervalMs(II)I
    .registers 3

    .line 192
    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/Utils;->getRangingTimingParams(I)Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    move-result-object p1

    .line 194
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getRangingIntervalFast()I

    move-result v0

    if-ne p0, v0, :cond_c

    const/4 p0, 0x3

    return p0

    .line 196
    :cond_c
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getRangingIntervalNormal()I

    move-result v0

    if-ne p0, v0, :cond_14

    const/4 p0, 0x1

    return p0

    .line 198
    :cond_14
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getRangingIntervalInfrequent()I

    move-result p1

    if-ne p0, p1, :cond_1c

    const/4 p0, 0x2

    return p0

    .line 201
    :cond_1c
    const-string p1, "Unsupported ranging interval ms "

    invoke-static {p1, p0}, Lcom/android/server/ranging/uwb/UwbAdapter$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0
.end method

.method public static groupByTechnology(Ljava/util/Collection;Landroid/ranging/SessionConfig;I)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 12

    .line 77
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x2

    if-ne p2, v1, :cond_3f

    .line 81
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/ranging/raw/RawRangingDevice;

    .line 82
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getDlTdoaRangingParams()Landroid/ranging/uwb/DlTdoaRangingParams;

    move-result-object v2

    if-eqz v2, :cond_35

    .line 83
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getDlTdoaRangingParams()Landroid/ranging/uwb/DlTdoaRangingParams;

    move-result-object v4

    .line 84
    invoke-virtual {v4}, Landroid/ranging/uwb/DlTdoaRangingParams;->getDeviceAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object v8

    .line 85
    new-instance v3, Lcom/android/server/ranging/uwb/DlTdoaConfig;

    .line 87
    invoke-virtual {v1}, Landroid/ranging/raw/RawRangingDevice;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v7

    move-object v5, p1

    move v6, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/server/ranging/uwb/DlTdoaConfig;-><init>(Landroid/ranging/uwb/DlTdoaRangingParams;Landroid/ranging/SessionConfig;ILandroid/ranging/RangingDevice;Landroid/ranging/uwb/UwbAddress;)V

    .line 85
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_37

    :cond_35
    move-object v5, p1

    move v6, p2

    :goto_37
    move-object p1, v5

    move p2, v6

    goto :goto_c

    .line 90
    :cond_3a
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0

    :cond_3f
    move-object v5, p1

    move v6, p2

    .line 93
    invoke-static {p0, v5, v6}, Lcom/android/server/ranging/common/ConfigurationUtils;->extractUnicastTechnologies(Ljava/util/Collection;Landroid/ranging/SessionConfig;I)Ljava/util/Set;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 94
    invoke-static {p0, v5, v6}, Lcom/android/server/ranging/common/ConfigurationUtils;->extractMulticastTechnologies(Ljava/util/Collection;Landroid/ranging/SessionConfig;I)Ljava/util/Set;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 95
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method
