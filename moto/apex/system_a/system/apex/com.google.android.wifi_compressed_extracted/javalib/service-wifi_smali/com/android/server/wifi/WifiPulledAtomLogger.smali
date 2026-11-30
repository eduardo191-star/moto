.class public Lcom/android/server/wifi/WifiPulledAtomLogger;
.super Ljava/lang/Object;
.source "WifiPulledAtomLogger.java"


# instance fields
.field private mApexVersionNumber:I

.field private final mContext:Landroid/content/Context;

.field private final mStatsManager:Landroid/app/StatsManager;

.field private mStatsPullAtomCallback:Landroid/app/StatsManager$StatsPullAtomCallback;

.field private mWifiBuildType:I

.field private final mWifiHandler:Landroid/os/Handler;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;


# direct methods
.method public static synthetic $r8$lambda$zUWGI90KxCOVJL-TdmGFfswY1Bc(Lcom/android/server/wifi/WifiPulledAtomLogger;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiPulledAtomLogger;->lambda$setPullAtomCallback$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleWifiComplexSettingsPull(Lcom/android/server/wifi/WifiPulledAtomLogger;ILjava/util/List;)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiPulledAtomLogger;->handleWifiComplexSettingsPull(ILjava/util/List;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleWifiConfiguredNetworkInfoPull(Lcom/android/server/wifi/WifiPulledAtomLogger;ILjava/util/List;)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiPulledAtomLogger;->handleWifiConfiguredNetworkInfoPull(ILjava/util/List;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleWifiSettingsPull(Lcom/android/server/wifi/WifiPulledAtomLogger;ILjava/util/List;)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiPulledAtomLogger;->handleWifiSettingsPull(ILjava/util/List;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleWifiVersionPull(Lcom/android/server/wifi/WifiPulledAtomLogger;ILjava/util/List;)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiPulledAtomLogger;->handleWifiVersionPull(ILjava/util/List;)I

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/app/StatsManager;Landroid/os/Handler;Landroid/content/Context;Lcom/android/server/wifi/WifiInjector;)V
    .registers 6

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiBuildType:I

    const/4 v0, -0x1

    .line 54
    iput v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mApexVersionNumber:I

    .line 58
    iput-object p1, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mStatsManager:Landroid/app/StatsManager;

    .line 59
    iput-object p2, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiHandler:Landroid/os/Handler;

    .line 60
    new-instance p1, Lcom/android/server/wifi/WifiPulledAtomLogger$WifiPullAtomCallback;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiPulledAtomLogger$WifiPullAtomCallback;-><init>(Lcom/android/server/wifi/WifiPulledAtomLogger;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mStatsPullAtomCallback:Landroid/app/StatsManager$StatsPullAtomCallback;

    .line 61
    iput-object p3, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mContext:Landroid/content/Context;

    .line 62
    iput-object p4, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-void
.end method

.method private static configHasUtf8Ssid(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 1

    .line 224
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {p0}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiSsid;->getUtf8Text()Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToAtomMultiInternetMode(I)I
    .registers 3

    const/4 v0, 0x1

    if-eqz p0, :cond_20

    const/4 v1, 0x2

    if-eq p0, v0, :cond_1f

    if-eq p0, v1, :cond_1d

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid multi-internet mode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiPulledAtomLogger"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_1d
    const/4 p0, 0x3

    return p0

    :cond_1f
    return v1

    :cond_20
    return v0
.end method

.method private handleWifiComplexSettingsPull(ILjava/util/List;)I
    .registers 4

    .line 192
    iget-object p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 193
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiSettingsStore()Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiSettingsStore;->getWifiMultiInternetMode()I

    move-result p0

    .line 192
    invoke-static {p0}, Lcom/android/server/wifi/WifiPulledAtomLogger;->frameworkToAtomMultiInternetMode(I)I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_13

    const/4 p0, 0x1

    return p0

    .line 197
    :cond_13
    invoke-static {p1, p0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(II)Landroid/util/StatsEvent;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    return p0
.end method

.method private handleWifiConfiguredNetworkInfoPull(ILjava/util/List;)I
    .registers 8

    .line 253
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 254
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiConfigManager()Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    const/16 v1, 0x3f2

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworks(I)Ljava/util/List;

    move-result-object v0

    .line 255
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 256
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v3

    if-nez v3, :cond_10

    .line 257
    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/wifi/WifiPulledAtomLogger;->wifiConfigToStatsEvent(ILandroid/net/wifi/WifiConfiguration;Z)Landroid/util/StatsEvent;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 261
    :cond_2b
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 262
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiNetworkSuggestionsManager()Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getAllApprovedNetworkSuggestions()Ljava/util/Set;

    move-result-object v0

    .line 263
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_39
    :goto_39
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_58

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiNetworkSuggestion;

    .line 264
    invoke-virtual {v1}, Landroid/net/wifi/WifiNetworkSuggestion;->getWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 265
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v4

    if-nez v4, :cond_39

    .line 266
    invoke-direct {p0, p1, v1, v3}, Lcom/android/server/wifi/WifiPulledAtomLogger;->wifiConfigToStatsEvent(ILandroid/net/wifi/WifiConfiguration;Z)Landroid/util/StatsEvent;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_39

    .line 270
    :cond_58
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 271
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getPasspointManager()Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getWifiConfigsForPasspointProfiles(Z)Ljava/util/List;

    move-result-object v0

    .line 272
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_66
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 273
    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/wifi/WifiPulledAtomLogger;->wifiConfigToStatsEvent(ILandroid/net/wifi/WifiConfiguration;Z)Landroid/util/StatsEvent;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_66

    .line 276
    :cond_7a
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 277
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiNetworkSuggestionsManager()Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    move-result-object v0

    .line 278
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getAllPasspointScanOptimizationSuggestionNetworks(Z)Ljava/util/List;

    move-result-object v0

    .line 279
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_88
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 280
    invoke-direct {p0, p1, v1, v3}, Lcom/android/server/wifi/WifiPulledAtomLogger;->wifiConfigToStatsEvent(ILandroid/net/wifi/WifiConfiguration;Z)Landroid/util/StatsEvent;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_88

    :cond_9c
    return v2
.end method

.method private handleWifiSettingsPull(ILjava/util/List;)I
    .registers 8

    .line 123
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiSettingsStore()Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    .line 126
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isScanAlwaysAvailable()Z

    move-result v1

    const/4 v2, 0x1

    .line 124
    invoke-static {p1, v2, v1}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x2

    .line 129
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiScanThrottleEnabled()Z

    move-result v3

    .line 127
    invoke-static {p1, v1, v3}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x3

    .line 132
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiScoringEnabled()Z

    move-result v3

    .line 130
    invoke-static {p1, v1, v3}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x4

    .line 135
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiPasspointEnabled()Z

    move-result v0

    .line 133
    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 137
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getFrameworkFacade()Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mContext:Landroid/content/Context;

    const-string v3, "non_persistent_mac_randomization_force_enabled"

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v3, v4}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_49

    move v0, v2

    goto :goto_4a

    :cond_49
    move v0, v4

    :goto_4a
    const/4 v1, 0x6

    .line 141
    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 147
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWakeupController()Lcom/android/server/wifi/WakeupController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WakeupController;->isEnabled()Z

    move-result v0

    const/4 v1, 0x5

    .line 145
    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 148
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 150
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getOpenNetworkNotifier()Lcom/android/server/wifi/OpenNetworkNotifier;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->isSettingEnabled()Z

    move-result v0

    const/4 v1, 0x7

    .line 148
    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 151
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 153
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result v0

    const/16 v1, 0x8

    .line 151
    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 157
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->getDryRunScorerPkgName()Ljava/lang/String;

    move-result-object v0

    .line 156
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/2addr v0, v2

    const/16 v1, 0x9

    .line 154
    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mContext:Landroid/content/Context;

    .line 160
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f02003e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    const/16 v1, 0xa

    .line 158
    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mContext:Landroid/content/Context;

    .line 164
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020015

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    const/16 v1, 0xb

    .line 162
    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    iget-object p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 168
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    .line 169
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getDeviceMobilityState()I

    move-result p0

    if-eqz p0, :cond_da

    goto :goto_db

    :cond_da
    move v2, v4

    :goto_db
    const/16 p0, 0xc

    .line 166
    invoke-static {p1, p0, v2}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IIZ)Landroid/util/StatsEvent;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return v4
.end method

.method private handleWifiVersionPull(ILjava/util/List;)I
    .registers 5

    .line 106
    iget v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiBuildType:I

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 108
    iget p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mApexVersionNumber:I

    invoke-static {p1, p0, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(III)Landroid/util/StatsEvent;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return v1

    .line 111
    :cond_f
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-nez v0, :cond_20

    .line 113
    const-string p0, "WifiPulledAtomLogger"

    const-string p1, "Failed to get package manager"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    .line 116
    :cond_20
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiPulledAtomLogger;->updateBuildTypeAndVersionCode(Landroid/content/pm/PackageManager;)V

    .line 118
    iget v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mApexVersionNumber:I

    iget p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiBuildType:I

    invoke-static {p1, v0, p0}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(III)Landroid/util/StatsEvent;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return v1
.end method

.method private synthetic lambda$setPullAtomCallback$0(Ljava/lang/Runnable;)V
    .registers 2

    .line 78
    iget-object p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private updateBuildTypeAndVersionCode(Landroid/content/pm/PackageManager;)V
    .registers 7

    const/high16 v0, 0x40000000    # 2.0f

    .line 203
    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object p1

    .line 206
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_35

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageInfo;

    .line 207
    iget-object v3, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const-string v4, ".android.wifi"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 208
    invoke-virtual {v0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v3

    long-to-int p1, v3

    iput p1, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mApexVersionNumber:I

    .line 209
    iget-object p1, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 210
    const-string v0, "com.android.wifi"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    move v2, v1

    goto :goto_36

    :cond_35
    const/4 p1, 0x0

    :cond_36
    :goto_36
    if-eqz v2, :cond_39

    goto :goto_3a

    :cond_39
    const/4 v1, 0x2

    .line 218
    :goto_3a
    iput v1, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiBuildType:I

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wifi Module package name is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", version is "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mApexVersionNumber:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiPulledAtomLogger"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private wifiConfigToStatsEvent(ILandroid/net/wifi/WifiConfiguration;Z)Landroid/util/StatsEvent;
    .registers 26

    move-object/from16 v0, p2

    .line 232
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v4

    iget-boolean v5, v0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 234
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v6

    .line 236
    invoke-static {v0}, Lcom/android/server/wifi/WifiPulledAtomLogger;->configHasUtf8Ssid(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v8

    move-object/from16 v1, p0

    iget-object v1, v1, Lcom/android/server/wifi/WifiPulledAtomLogger;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 237
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getSsidTranslator()Lcom/android/server/wifi/SsidTranslator;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/SsidTranslator;->isSsidTranslationEnabled()Z

    move-result v9

    .line 239
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasNeverDetectedCaptivePortal()Z

    move-result v1

    xor-int/lit8 v11, v1, 0x1

    iget-boolean v12, v0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    .line 241
    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->convertSecurityModeToProto(Landroid/net/wifi/WifiConfiguration;)I

    move-result v13

    .line 242
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getMacRandomizationSetting()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics;->convertMacRandomizationToProto(I)I

    move-result v14

    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 243
    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics;->convertMeteredOverrideToProto(I)I

    move-result v15

    .line 244
    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->convertEapMethodToProto(Landroid/net/wifi/WifiConfiguration;)I

    move-result v16

    .line 245
    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->convertEapInnerMethodToProto(Landroid/net/wifi/WifiConfiguration;)I

    move-result v17

    .line 246
    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->isFreeOpenRoaming(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v18

    .line 247
    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->isSettledOpenRoaming(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v19

    .line 248
    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->convertTofuConnectionStateToProto(Landroid/net/wifi/WifiConfiguration;)I

    move-result v20

    .line 249
    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->convertTofuDialogStateToProto(Landroid/net/wifi/WifiConfiguration;)I

    move-result v21

    const-wide/16 v2, 0x0

    const/4 v10, 0x0

    move/from16 v1, p1

    move/from16 v7, p3

    .line 229
    invoke-static/range {v1 .. v21}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IJZZZZZZZZZIIIIIZZII)Landroid/util/StatsEvent;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public setPullAtomCallback(I)V
    .registers 5

    .line 70
    iget-object v0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mStatsManager:Landroid/app/StatsManager;

    if-nez v0, :cond_18

    .line 71
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "StatsManager is null. Failed to set wifi pull atom callback for atomTag="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiPulledAtomLogger"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 75
    :cond_18
    new-instance v1, Lcom/android/server/wifi/WifiPulledAtomLogger$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiPulledAtomLogger$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiPulledAtomLogger;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger;->mStatsPullAtomCallback:Landroid/app/StatsManager$StatsPullAtomCallback;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1, p0}, Landroid/app/StatsManager;->setPullAtomCallback(ILandroid/app/StatsManager$PullAtomMetadata;Ljava/util/concurrent/Executor;Landroid/app/StatsManager$StatsPullAtomCallback;)V

    return-void
.end method
