.class public Lcom/android/server/wifi/NetworkSuggestionNominator;
.super Ljava/lang/Object;
.source "NetworkSuggestionNominator.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;


# instance fields
.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

.field private final mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;


# direct methods
.method public static synthetic $r8$lambda$qj8x3CEExZBMpZ85Rkxx21Olg1A(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wifi/NetworkSuggestionNominator;->lambda$findMatchedPasspointSuggestionNetworks$0(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLocalLog(Lcom/android/server/wifi/NetworkSuggestionNominator;)Lcom/android/wifi/x/android/util/LocalLog;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiPseudonymManager;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V
    .registers 8

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 72
    iput-object p2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 73
    iput-object p3, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 74
    iput-object p4, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 75
    iput-object p5, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    .line 76
    iput-object p6, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 77
    iput-object p7, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    return-void
.end method

.method private addOrUpdateSuggestionToWifiConfigManger(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 6

    .line 131
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 132
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 133
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    if-eqz v1, :cond_58

    .line 135
    iget-object p1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "is already in the WifiConfigManager"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 136
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result p1

    if-nez p1, :cond_a7

    iget-object p1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v0, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 137
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->tryEnableNetwork(I)Z

    move-result p1

    if-nez p1, :cond_a7

    .line 138
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Ignoring blocked network: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 139
    invoke-static {v1}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 138
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void

    .line 143
    :cond_58
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v2, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, p1, v3}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p1

    .line 145
    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result v1

    .line 149
    iget-object v2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    if-nez v1, :cond_73

    .line 146
    const-string p0, "Failed to add network suggestion"

    invoke-virtual {v2, p0}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void

    .line 149
    :cond_73
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is added in the WifiConfigManager"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 152
    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    .line 154
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result p1

    invoke-virtual {v0, p1, v3}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    move-result p1

    if-nez p1, :cond_a7

    .line 156
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    const-string p1, "Failed to make network suggestion selectable"

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    :cond_a7
    return-void
.end method

.method private addOrUpdateSuggestionsToWifiConfigManger(Ljava/util/List;)V
    .registers 4

    .line 118
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ScanDetail;

    .line 119
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 120
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForScanDetail(Lcom/android/server/wifi/ScanDetail;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 121
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_4

    .line 124
    :cond_1f
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 125
    invoke-direct {p0, v1}, Lcom/android/server/wifi/NetworkSuggestionNominator;->addOrUpdateSuggestionToWifiConfigManger(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    goto :goto_23

    :cond_33
    return-void
.end method

.method private findMatchedPasspointSuggestionNetworks(Ljava/util/List;Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;ZZZLjava/util/Set;Z)V
    .registers 18

    .line 204
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 205
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    .line 206
    iget-boolean v1, v3, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v1, :cond_1a

    goto :goto_4

    .line 209
    :cond_1a
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    iget-object v2, v3, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    .line 210
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForFqdn(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 211
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 212
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No user approved suggestion for FQDN:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v3, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    goto :goto_4

    .line 216
    :cond_3e
    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticLambda1;

    invoke-direct {v2, v3}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticLambda1;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 217
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 220
    invoke-interface {v1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v1

    .line 221
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-nez v2, :cond_77

    .line 222
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Suggestion is missing for passpoint FQDN: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v3, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " profile key: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 222
    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    goto :goto_4

    :cond_77
    move-object v2, p0

    move v4, p3

    move v5, p4

    move v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    .line 226
    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/NetworkSuggestionNominator;->isNetworkAvailableToAutoConnect(Landroid/net/wifi/WifiConfiguration;ZZZLjava/util/Set;Z)Z

    move-result v9

    .line 232
    iget-object v4, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    if-nez v9, :cond_8c

    .line 229
    invoke-virtual {v4, v3}, Lcom/android/server/wifi/WifiPseudonymManager;->retrievePseudonymOnFailureTimeoutExpired(Landroid/net/wifi/WifiConfiguration;)V

    goto/16 :goto_4

    .line 232
    :cond_8c
    invoke-virtual {v4, v3}, Lcom/android/server/wifi/WifiPseudonymManager;->updateWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    .line 235
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/ScanDetail;

    invoke-virtual {p2, v1, v3, v0}, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->put(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V

    goto/16 :goto_4

    :cond_9e
    return-void
.end method

.method private findMatchedSuggestionNetworks(Ljava/util/List;Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;ZZZLjava/util/Set;Z)V
    .registers 20

    .line 244
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/android/server/wifi/ScanDetail;

    .line 245
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 246
    invoke-virtual {v1, v8}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForScanDetail(Lcom/android/server/wifi/ScanDetail;)Ljava/util/Set;

    move-result-object v1

    .line 247
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1e

    goto :goto_4

    .line 250
    :cond_1e
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_2a

    .line 251
    iget-object v2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSuggestionMoreThanOneSuggestionForSingleScanResult()V

    .line 253
    :cond_2a
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2e
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 254
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v10, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 256
    iget-object v2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 257
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-nez v2, :cond_68

    .line 259
    iget-object v2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "hasn\'t add to WifiConfigManager?"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    goto :goto_2e

    .line 263
    :cond_68
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    if-eqz v3, :cond_83

    iget-object v3, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 264
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    if-eqz v3, :cond_83

    .line 266
    iget-object v3, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 267
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v1

    .line 266
    invoke-virtual {v3, v1}, Lcom/android/server/wifi/WifiMetrics;->addSuggestionExistsForSavedNetwork(Ljava/lang/String;)V

    .line 269
    :cond_83
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result v1

    if-nez v1, :cond_b0

    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v3, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 270
    invoke-virtual {v1, v3}, Lcom/android/server/wifi/WifiConfigManager;->tryEnableNetwork(I)Z

    move-result v1

    if-nez v1, :cond_b0

    .line 271
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Ignoring blocklisted network: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 272
    invoke-static {v2}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 271
    invoke-virtual {v1, v2}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    goto/16 :goto_2e

    :cond_b0
    move-object v0, p0

    move/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v5, p6

    move/from16 v6, p7

    move-object v1, v2

    move v2, p3

    .line 275
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/NetworkSuggestionNominator;->isNetworkAvailableToAutoConnect(Landroid/net/wifi/WifiConfiguration;ZZZLjava/util/Set;Z)Z

    move-result v11

    .line 282
    iget-object v2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    if-nez v11, :cond_c8

    .line 278
    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->retrievePseudonymOnFailureTimeoutExpired(Landroid/net/wifi/WifiConfiguration;)V

    goto/16 :goto_2e

    .line 282
    :cond_c8
    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->updateWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    .line 284
    invoke-virtual {p2, v10, v1, v8}, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->put(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V

    goto/16 :goto_2e

    :cond_d0
    return-void
.end method

.method private isCarrierNetworkAvailableToAutoConnect(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    .line 331
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    const/4 p0, 0x1

    return p0

    .line 335
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_28

    .line 336
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "SIM is not present for subId: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v1

    :cond_28
    const/4 v0, 0x0

    .line 339
    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v0

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 340
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isCarrierNetworkFromNonDefaultDataSim(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 341
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Ignoring carrier network from non default data SIM, network: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 342
    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 341
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v1

    .line 345
    :cond_4f
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    iget-boolean v3, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    .line 346
    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isCarrierNetworkOffloadEnabled(IZ)Z

    move-result v0

    if-nez v0, :cond_82

    .line 347
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Carrier offload is disabled for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 348
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz v2, :cond_6b

    const-string v2, "merged"

    goto :goto_6d

    :cond_6b
    const-string v2, "unmerged"

    :goto_6d
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " network from subId: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 347
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v1

    .line 352
    :cond_82
    invoke-direct {p0, p1}, Lcom/android/server/wifi/NetworkSuggestionNominator;->isSimBasedNetworkAvailableToAutoConnect(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    return p0
.end method

.method private isNetworkAvailableToAutoConnect(Landroid/net/wifi/WifiConfiguration;ZZZLjava/util/Set;Z)Z
    .registers 15

    .line 295
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 297
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isMandatoryParameterSetForServerCertValidation()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 298
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Ignoring insecure enterprise network: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v1

    :cond_2b
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    .line 302
    invoke-direct/range {v2 .. v7}, Lcom/android/server/wifi/NetworkSuggestionNominator;->shouldIgnoreBasedOnChecksForTrustedOrOemPaidOrOemPrivateOrRestricted(Landroid/net/wifi/WifiConfiguration;ZZZLjava/util/Set;)Z

    move-result p0

    if-eqz p0, :cond_4f

    .line 305
    iget-object p0, v2, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Ignoring network since it needs corresponding NetworkRequest: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 306
    invoke-static {v3}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 305
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v1

    .line 309
    :cond_4f
    invoke-direct {v2, v3}, Lcom/android/server/wifi/NetworkSuggestionNominator;->isCarrierNetworkAvailableToAutoConnect(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    if-nez p0, :cond_56

    return v1

    .line 312
    :cond_56
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p0

    if-eqz p0, :cond_5f

    iget-object p0, v3, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    goto :goto_61

    :cond_5f
    iget-object p0, v3, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 313
    :goto_61
    iget-object p1, v2, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p1, v3}, Lcom/android/server/wifi/WifiConfigManager;->isNonCarrierMergedNetworkTemporarilyDisabled(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p1

    if-eqz p1, :cond_7d

    .line 314
    iget-object p1, v2, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Ignoring non-carrier-merged network: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v1

    .line 317
    :cond_7d
    iget-object p1, v2, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiConfigManager;->isNetworkTemporarilyDisabledByUser(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_99

    .line 318
    iget-object p1, v2, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Ignoring user disabled network: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v1

    .line 321
    :cond_99
    invoke-static {}, Lcom/android/wifi/x/android/security/Flags;->aapmFeatureDisableInsecureWifiAutojoin()Z

    move-result p1

    if-eqz p1, :cond_bb

    if-eqz p6, :cond_bb

    .line 323
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->isAutoJoinInAdvancedProtectionModeEnabled()Z

    move-result p1

    if-nez p1, :cond_bb

    .line 324
    iget-object p1, v2, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Ignoring auto join disabled on AAP network: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v1

    .line 327
    :cond_bb
    iget-boolean p0, v3, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    return p0
.end method

.method private isSimBasedNetworkAvailableToAutoConnect(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    .line 356
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 v1, 0x1

    if-eqz v0, :cond_65

    .line 357
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_65

    .line 360
    :cond_c
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 361
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 362
    iget-object v2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->requiresImsiEncryption(I)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_35

    iget-object v2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 363
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isImsiEncryptionInfoAvailable(I)Z

    move-result v2

    if-nez v2, :cond_35

    .line 364
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring SIM based network IMSI encryption info not Available, subId: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v3

    .line 368
    :cond_35
    iget-object v2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v2

    if-eqz v2, :cond_65

    .line 369
    iget-object v2, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    .line 370
    invoke-virtual {v2, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->getValidPseudonymInfo(I)Ljava/util/Optional;

    move-result-object v2

    .line 371
    invoke-static {v2}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticBackport0;->m(Ljava/util/Optional;)Z

    move-result v2

    if-eqz v2, :cond_65

    .line 373
    iget-object p0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ignoring SIM based network because there isn\'t any valid pseudonym, subId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " carrierId: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v3

    :cond_65
    :goto_65
    return v1
.end method

.method private static synthetic lambda$findMatchedPasspointSuggestionNetworks$0(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 2

    .line 217
    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 218
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getPasspointUniqueId()Ljava/lang/String;

    move-result-object p1

    .line 219
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getPasspointUniqueId()Ljava/lang/String;

    move-result-object p0

    .line 217
    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private shouldIgnoreBasedOnChecksForTrustedOrOemPaidOrOemPrivateOrRestricted(Landroid/net/wifi/WifiConfiguration;ZZZLjava/util/Set;)Z
    .registers 6

    const/4 p0, 0x1

    if-nez p2, :cond_8

    .line 166
    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    if-nez p2, :cond_8

    return p0

    .line 169
    :cond_8
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p5, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1f

    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    const/16 p5, 0x3e8

    if-eq p2, p5, :cond_1f

    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    if-eqz p2, :cond_1f

    return p0

    .line 177
    :cond_1f
    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    const/4 p5, 0x0

    if-eqz p2, :cond_37

    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    if-eqz p2, :cond_37

    if-nez p3, :cond_2d

    if-nez p4, :cond_2d

    return p0

    :cond_2d
    if-eqz p3, :cond_32

    .line 182
    iput-boolean p5, p1, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    goto :goto_45

    :cond_32
    if-eqz p4, :cond_45

    .line 184
    iput-boolean p5, p1, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    goto :goto_45

    :cond_37
    if-nez p3, :cond_3e

    .line 188
    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    if-eqz p2, :cond_3e

    return p0

    :cond_3e
    if-nez p4, :cond_45

    .line 192
    iget-boolean p1, p1, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    if-eqz p1, :cond_45

    return p0

    :cond_45
    :goto_45
    return p5
.end method


# virtual methods
.method public getId()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 389
    const-string p0, "NetworkSuggestionNominator"

    return-object p0
.end method

.method public nominateNetworks(Ljava/util/List;Ljava/util/List;ZZZLjava/util/Set;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;)V
    .registers 16

    .line 94
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    return-void

    .line 97
    :cond_7
    new-instance v2, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;

    const/4 v1, 0x0

    invoke-direct {v2, p0, v1}, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;-><init>(Lcom/android/server/wifi/NetworkSuggestionNominator;Lcom/android/server/wifi/NetworkSuggestionNominator-IA;)V

    .line 98
    iget-object v1, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->isAapmEnabled()Z

    move-result v7

    move-object v0, p0

    if-eqz p2, :cond_20

    move-object v1, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    .line 100
    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/NetworkSuggestionNominator;->findMatchedPasspointSuggestionNetworks(Ljava/util/List;Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;ZZZLjava/util/Set;Z)V

    move-object v1, p1

    goto :goto_25

    :cond_20
    move-object v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    .line 106
    :goto_25
    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/NetworkSuggestionNominator;->findMatchedSuggestionNetworks(Ljava/util/List;Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;ZZZLjava/util/Set;Z)V

    .line 110
    invoke-virtual {v2}, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_36

    .line 111
    iget-object v0, p0, Lcom/android/server/wifi/NetworkSuggestionNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    const-string v1, "did not see any matching auto-join enabled network suggestions."

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void

    .line 113
    :cond_36
    invoke-virtual {v2, p7}, Lcom/android/server/wifi/NetworkSuggestionNominator$MatchMetaInfo;->findConnectableNetworksAndHighestPriority(Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;)V

    return-void
.end method

.method public update(Ljava/util/List;)V
    .registers 2

    .line 84
    invoke-direct {p0, p1}, Lcom/android/server/wifi/NetworkSuggestionNominator;->addOrUpdateSuggestionsToWifiConfigManger(Ljava/util/List;)V

    return-void
.end method
