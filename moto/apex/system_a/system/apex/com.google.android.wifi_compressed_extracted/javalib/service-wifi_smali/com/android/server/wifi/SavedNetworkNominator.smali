.class public Lcom/android/server/wifi/SavedNetworkNominator;
.super Ljava/lang/Object;
.source "SavedNetworkNominator.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;


# instance fields
.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

.field private final mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConfigManager;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiPseudonymManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V
    .registers 8

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 56
    iput-object p2, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 57
    iput-object p3, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 58
    iput-object p4, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    .line 59
    iput-object p5, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 60
    iput-object p6, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 61
    iput-object p7, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    return-void
.end method

.method private findMatchedPasspointNetworks(Ljava/util/List;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;)V
    .registers 6

    .line 227
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 228
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 229
    iget-boolean v2, v1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eqz v2, :cond_19

    goto :goto_3d

    .line 232
    :cond_19
    iget-boolean v2, v1, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    if-nez v2, :cond_1e

    goto :goto_4

    .line 235
    :cond_1e
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SavedNetworkNominator;->isNetworkSimBasedCredential(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SavedNetworkNominator;->isSimBasedNetworkAbleToAutoJoin(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-nez v2, :cond_30

    .line 236
    iget-object v0, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->retrievePseudonymOnFailureTimeoutExpired(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_4

    .line 239
    :cond_30
    iget-object v2, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->updateWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    .line 241
    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/ScanDetail;

    invoke-interface {p2, v0, v1}, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;->onConnectable(Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_4

    :cond_3d
    :goto_3d
    return-void
.end method

.method private findMatchedSavedNetworks(Ljava/util/List;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;)V
    .registers 15

    .line 114
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ScanDetail;

    .line 115
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v2

    .line 124
    iget-object v3, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 125
    invoke-virtual {v3, v1}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworkForScanDetailAndCache(Lcom/android/server/wifi/ScanDetail;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    if-nez v3, :cond_1d

    goto :goto_4

    .line 129
    :cond_1d
    invoke-static {v3}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 131
    iget-object v4, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiDeviceStateChangeManager:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->isAapmEnabled()Z

    move-result v4

    .line 132
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2b
    :goto_2b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiConfiguration;

    if-nez v5, :cond_3a

    goto :goto_2b

    .line 139
    :cond_3a
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v6

    if-nez v6, :cond_2b

    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->isEphemeral()Z

    move-result v6

    if-eqz v6, :cond_47

    goto :goto_2b

    .line 144
    :cond_47
    iget-boolean v6, v5, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    if-nez v6, :cond_5f

    .line 145
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Ignoring auto join disabled SSID: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    goto :goto_2b

    .line 149
    :cond_5f
    invoke-static {}, Lcom/android/wifi/x/android/security/Flags;->aapmFeatureDisableInsecureWifiAutojoin()Z

    move-result v6

    if-eqz v6, :cond_81

    if-eqz v4, :cond_81

    .line 151
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->isAutoJoinInAdvancedProtectionModeEnabled()Z

    move-result v6

    if-nez v6, :cond_81

    .line 152
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Ignoring auto join disabled on AAP SSID: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    goto :goto_2b

    .line 157
    :cond_81
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v6

    const/4 v7, 0x1

    .line 158
    invoke-virtual {v6, v7}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setSeenInLastQualifiedNetworkSelection(Z)V

    .line 159
    iget-object v7, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v7, v5}, Lcom/android/server/wifi/WifiConfigManager;->isNonCarrierMergedNetworkTemporarilyDisabled(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v7

    if-eqz v7, :cond_a5

    .line 160
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Ignoring non-carrier-merged SSID: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    goto :goto_2b

    .line 163
    :cond_a5
    iget-object v7, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v8, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/android/server/wifi/WifiConfigManager;->isNetworkTemporarilyDisabledByUser(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c4

    .line 164
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Ignoring user disabled SSID: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    goto/16 :goto_2b

    .line 167
    :cond_c4
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result v6

    if-nez v6, :cond_df

    .line 168
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Ignoring network selection disabled SSID: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    goto/16 :goto_2b

    .line 171
    :cond_df
    iget-object v6, v5, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    const-string v7, ". Skip "

    const-string v8, "Network "

    if-eqz v6, :cond_120

    const-string v9, "any"

    invoke-virtual {v6, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_120

    iget-object v6, v5, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    iget-object v9, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 172
    invoke-virtual {v6, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_120

    .line 175
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " has specified BSSID "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    goto/16 :goto_2b

    .line 180
    :cond_120
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getBssidAllowlistInternal()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_193

    .line 182
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v9

    const-string v10, " has specified BSSID list "

    if-eqz v9, :cond_151

    .line 183
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    goto/16 :goto_2b

    .line 188
    :cond_151
    invoke-interface {v6}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v9

    new-instance v11, Lcom/android/server/wifi/SavedNetworkNominator$$ExternalSyntheticLambda0;

    invoke-direct {v11}, Lcom/android/server/wifi/SavedNetworkNominator$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v9, v11}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v9

    .line 189
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v11

    invoke-interface {v9, v11}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    .line 190
    iget-object v11, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-interface {v9, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_193

    .line 191
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    goto/16 :goto_2b

    .line 197
    :cond_193
    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->isNetworkSimBasedCredential(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v6

    if-eqz v6, :cond_1b9

    .line 198
    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->isSimBasedNetworkAbleToAutoJoin(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v6

    if-nez v6, :cond_1b9

    .line 199
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Ignoring SIM auto join disabled SSID: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    .line 200
    iget-object v6, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {v6, v5}, Lcom/android/server/wifi/WifiPseudonymManager;->retrievePseudonymOnFailureTimeoutExpired(Landroid/net/wifi/WifiConfiguration;)V

    goto/16 :goto_2b

    .line 203
    :cond_1b9
    iget-object v6, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {v6, v5}, Lcom/android/server/wifi/WifiPseudonymManager;->updateWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    .line 207
    iget-boolean v6, v5, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    if-eqz v6, :cond_1dc

    .line 208
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " has external score."

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    goto/16 :goto_2b

    .line 212
    :cond_1dc
    iget-object v6, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 213
    invoke-virtual {v6, v5, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->shouldBeIgnoredBySecureSuggestionFromSameCarrier(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)Z

    move-result v6

    if-eqz v6, :cond_200

    .line 215
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Open Network "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " has a secure network suggestion from same carrier."

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    goto/16 :goto_2b

    .line 219
    :cond_200
    iget-object v6, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v5, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 220
    invoke-virtual {v6, v5}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    .line 219
    invoke-interface {p2, v1, v5}, Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;->onConnectable(Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)V

    goto/16 :goto_2b

    :cond_20d
    return-void
.end method

.method private isImsiProtectionApprovalNeeded(II)Z
    .registers 5

    .line 294
    iget-object v0, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 295
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result p1

    if-eqz p1, :cond_12

    goto :goto_22

    .line 298
    :cond_12
    iget-object p1, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->hasUserApprovedImsiPrivacyExemptionForCarrier(I)Z

    move-result p1

    if-eqz p1, :cond_1b

    return v1

    .line 301
    :cond_1b
    iget-object p0, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->sendImsiProtectionExemptionNotificationIfRequired(I)V

    const/4 p0, 0x1

    return p0

    :cond_22
    :goto_22
    return v1
.end method

.method private isNetworkSimBasedCredential(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    if-eqz p1, :cond_e

    .line 288
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz p0, :cond_e

    .line 289
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private isSimBasedNetworkAbleToAutoJoin(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 8

    .line 246
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_b

    .line 247
    iget-object v0, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getDefaultDataSimCarrierId()I

    move-result v0

    .line 248
    :cond_b
    iget-object v1, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result v1

    .line 250
    iget-object v2, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_30

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No SIM card is good for Network "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 252
    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 251
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    return v3

    .line 256
    :cond_30
    iget-object v2, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->requiresImsiEncryption(I)Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_59

    .line 258
    iget-object v2, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isImsiEncryptionInfoAvailable(I)Z

    move-result v2

    if-nez v2, :cond_57

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignore. Imsi protection required but not available for Network "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 260
    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 259
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    return v3

    :cond_57
    move v2, v4

    goto :goto_5a

    :cond_59
    move v2, v3

    .line 264
    :goto_5a
    iget-object v5, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v5, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v5

    if-eqz v5, :cond_8b

    .line 266
    iget-object v2, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiPseudonymManager;->getValidPseudonymInfo(I)Ljava/util/Optional;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticBackport0;->m(Ljava/util/Optional;)Z

    move-result v2

    if-eqz v2, :cond_8a

    .line 267
    iget-object p0, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Ignore. There isn\'t any valid pseudonym, subId: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " carrierId: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return v3

    :cond_8a
    move v2, v4

    :cond_8b
    if-nez v2, :cond_ab

    .line 272
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/SavedNetworkNominator;->isImsiProtectionApprovalNeeded(II)Z

    move-result v0

    if-eqz v0, :cond_ab

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignore. Imsi protection exemption needed for Network "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 274
    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 273
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    return v3

    :cond_ab
    const/4 v0, 0x0

    .line 278
    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v0

    if-eqz v0, :cond_d0

    iget-object v0, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 279
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isCarrierNetworkFromNonDefaultDataSim(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_d0

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No default SIM is used for metered Network: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 281
    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 280
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SavedNetworkNominator;->localLog(Ljava/lang/String;)V

    return v3

    :cond_d0
    return v4
.end method

.method private localLog(Ljava/lang/String;)V
    .registers 2

    .line 65
    iget-object p0, p0, Lcom/android/server/wifi/SavedNetworkNominator;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getId()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 81
    const-string p0, "SavedNetworkNominator"

    return-object p0
.end method

.method public nominateNetworks(Ljava/util/List;Ljava/util/List;ZZZLjava/util/Set;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;)V
    .registers 8

    if-eqz p1, :cond_5

    .line 104
    invoke-direct {p0, p1, p7}, Lcom/android/server/wifi/SavedNetworkNominator;->findMatchedSavedNetworks(Ljava/util/List;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;)V

    :cond_5
    if-eqz p2, :cond_a

    .line 107
    invoke-direct {p0, p2, p7}, Lcom/android/server/wifi/SavedNetworkNominator;->findMatchedPasspointNetworks(Ljava/util/List;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;)V

    :cond_a
    return-void
.end method

.method public update(Ljava/util/List;)V
    .registers 2

    .line 0
    return-void
.end method
