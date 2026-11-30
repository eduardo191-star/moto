.class public Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;
.super Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;
.source "WifiPdCapabilitiesAdapter.java"


# instance fields
.field private mCachedPdMacAddress:Landroid/net/MacAddress;

.field private final mContext:Landroid/content/Context;

.field private final mWifiManager:Landroid/net/wifi/WifiManager;

.field private final mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

.field private final mWifiStateReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$v_5RvYRxlt_YpfCnOZ32WzepIT0(Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;Landroid/net/MacAddress;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->lambda$new$0(Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;Landroid/net/MacAddress;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V
    .registers 5

    .line 86
    invoke-direct {p0, p2}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;-><init>(Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mCachedPdMacAddress:Landroid/net/MacAddress;

    .line 164
    new-instance v1, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$1;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$1;-><init>(Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;)V

    iput-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mWifiStateReceiver:Landroid/content/BroadcastReceiver;

    .line 87
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mContext:Landroid/content/Context;

    .line 89
    invoke-static {p1}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_39

    .line 90
    const-class v0, Landroid/net/wifi/rtt/WifiRttManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/rtt/WifiRttManager;

    iput-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    .line 91
    const-class v1, Landroid/net/wifi/WifiManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 93
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v1, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    .line 92
    invoke-virtual {v0, p1, v1}, Landroid/net/wifi/rtt/WifiRttManager;->registerProximityDetectionMacAddressCallback(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    return-void

    .line 100
    :cond_39
    iput-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    .line 101
    iput-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-void
.end method

.method private getPrximityDetectionMacAddress()Landroid/net/MacAddress;
    .registers 2

    .line 158
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mCachedPdMacAddress:Landroid/net/MacAddress;

    if-nez v0, :cond_c

    .line 159
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    invoke-virtual {v0}, Landroid/net/wifi/rtt/WifiRttManager;->getProximityDetectionRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mCachedPdMacAddress:Landroid/net/MacAddress;

    .line 161
    :cond_c
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mCachedPdMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public static isSupported(Landroid/content/Context;)Z
    .registers 5

    .line 69
    const-class v0, Landroid/net/wifi/rtt/WifiRttManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/rtt/WifiRttManager;

    const/4 v1, 0x0

    .line 71
    :try_start_9
    const-string v2, "rangingStackUpdates26Q2"

    invoke-static {v2}, Lcom/android/server/ranging/RangingInjector;->isFlagEnabled(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_31

    const-class v2, Lcom/android/x/ranging/com/android/wifi/flags/Flags;

    const-string v3, "proximityRanging"

    .line 72
    invoke-static {v2, v3}, Lcom/android/server/ranging/RangingInjector;->isFlagEnabled(Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_31

    .line 74
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v2, "android.hardware.wifi.rtt"

    invoke-virtual {p0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_31

    if-eqz v0, :cond_31

    .line 76
    invoke-virtual {v0}, Landroid/net/wifi/rtt/WifiRttManager;->getProximityDetectionCharacteristics()Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;

    move-result-object p0
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_2d} :catch_31

    if-eqz p0, :cond_31

    const/4 p0, 0x1

    return p0

    :catch_31
    :cond_31
    return v1
.end method

.method private synthetic lambda$new$0(Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;Landroid/net/MacAddress;)V
    .registers 3

    .line 95
    iput-object p2, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mCachedPdMacAddress:Landroid/net/MacAddress;

    .line 96
    invoke-virtual {p0}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->getAvailability()I

    move-result p0

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->onAvailabilityChange(II)V

    return-void
.end method


# virtual methods
.method public getAvailability()I
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 109
    :cond_6
    invoke-virtual {v0}, Landroid/net/wifi/rtt/WifiRttManager;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-direct {p0}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->getPrximityDetectionMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    if-nez v0, :cond_14

    const/4 p0, 0x4

    return p0

    .line 111
    :cond_14
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    invoke-virtual {p0}, Landroid/net/wifi/rtt/WifiRttManager;->isAvailable()Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 p0, 0x3

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method public getCapabilities()Landroid/ranging/RangingCapabilities$TechnologyCapabilities;
    .registers 6

    .line 121
    invoke-virtual {p0}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->getAvailability()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_9

    const/4 p0, 0x0

    return-object p0

    .line 124
    :cond_9
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    .line 125
    invoke-virtual {v0}, Landroid/net/wifi/rtt/WifiRttManager;->getProximityDetectionCharacteristics()Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;

    move-result-object v0

    .line 126
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 127
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->isUnauthenticatedPasnModeSupported()Z

    move-result v3

    if-eqz v3, :cond_22

    const/4 v3, 0x0

    .line 128
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 130
    :cond_22
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->isAuthenticatedPasnModeSupported()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_30

    .line 131
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 133
    :cond_30
    iget-object v3, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v3, v1, v4}, Landroid/net/wifi/WifiManager;->getUsableChannels(II)Ljava/util/List;

    move-result-object v1

    .line 134
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$$ExternalSyntheticLambda0;-><init>()V

    .line 135
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 136
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 138
    new-instance v3, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

    invoke-direct {v3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;-><init>()V

    .line 139
    invoke-virtual {v3, v2}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->setSupportedPasnModes(Ljava/util/Set;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

    move-result-object v2

    .line 140
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->is80211mcBasedRangingSupported()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->set80211mcSupported(Z)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

    move-result-object v2

    .line 141
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->isNtbIstaRoleSupported()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->set80211azNtbSupported(Z)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

    move-result-object v2

    .line 143
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->getMinAllowedRangingInterval80211mcMillis()I

    move-result v3

    .line 142
    invoke-virtual {v2, v3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->set80211mcMinRangingIntervalMillis(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

    move-result-object v2

    .line 145
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->getMinAllowedRangingIntervalNtbMillis()I

    move-result v3

    .line 144
    invoke-virtual {v2, v3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->set80211azNtbMinRangingIntervalMillis(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

    move-result-object v2

    .line 146
    invoke-virtual {v2, v1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->setSupportedDiscoveryChannelFrequenciesMhz(Ljava/util/Set;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

    move-result-object v1

    .line 147
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->isNtbIstaRoleSupported()Z

    move-result v2

    if-eqz v2, :cond_85

    .line 148
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->getMaxSupportedPreambleNtb()I

    move-result v2

    goto :goto_89

    .line 149
    :cond_85
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->getMaxSupportedPreamble80211mcBased()I

    move-result v2

    .line 147
    :goto_89
    invoke-virtual {v1, v2}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->setMaxPreamble(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

    move-result-object v1

    .line 150
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->isNtbIstaRoleSupported()Z

    move-result v2

    if-eqz v2, :cond_98

    .line 151
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->getMaxSupportedPacketWidthNtb()I

    move-result v0

    goto :goto_9c

    .line 152
    :cond_98
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;->getMaxSupportedPacketWidth80211mcBased()I

    move-result v0

    .line 150
    :goto_9c
    invoke-virtual {v1, v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->setMaxChannelWidth(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

    move-result-object v0

    .line 153
    invoke-direct {p0}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->getPrximityDetectionMacAddress()Landroid/net/MacAddress;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->setProximityDetectionMacAddress(Landroid/net/MacAddress;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

    move-result-object p0

    .line 154
    invoke-virtual {p0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->build()Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    move-result-object p0

    return-object p0
.end method
