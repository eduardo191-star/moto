.class interface abstract Lcom/android/server/wifi/ISupplicantStaIfaceHal;
.super Ljava/lang/Object;
.source "ISupplicantStaIfaceHal.java"


# virtual methods
.method public abstract addDppPeerUri(Ljava/lang/String;Ljava/lang/String;)I
.end method

.method public abstract addHlpReq(Ljava/lang/String;[B[B)Z
.end method

.method public addQosPolicyRequestForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract addRxFilter(Ljava/lang/String;I)Z
.end method

.method public cancelUsdPublish(Ljava/lang/String;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public cancelUsdSubscribe(Ljava/lang/String;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public abstract connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z
.end method

.method public abstract deregisterDeathHandler()Z
.end method

.method public abstract disableCurrentNetwork(Ljava/lang/String;)Z
.end method

.method public disableMscs(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public abstract disconnect(Ljava/lang/String;)Z
.end method

.method public abstract dump(Ljava/io/PrintWriter;)V
.end method

.method public abstract enableAutoReconnect(Ljava/lang/String;Z)Z
.end method

.method public enableMscs(Landroid/net/wifi/MscsParams;Ljava/lang/String;)V
    .registers 3

    .line 0
    return-void
.end method

.method public abstract enableVerboseLogging(ZZ)V
.end method

.method public abstract flushAllHlp(Ljava/lang/String;)Z
.end method

.method public abstract generateDppBootstrapInfoForResponder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;
.end method

.method public generateSelfDppConfiguration(Ljava/lang/String;Ljava/lang/String;[B)Z
    .registers 4

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract getAdvancedCapabilities(Ljava/lang/String;)Ljava/util/BitSet;
.end method

.method public abstract getConnectionCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;
.end method

.method public abstract getConnectionMloLinksInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;
.end method

.method public abstract getCurrentNetworkEapAnonymousIdentity(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getCurrentNetworkSecurityParams(Ljava/lang/String;)Landroid/net/wifi/SecurityParams;
.end method

.method public abstract getMacAddress(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getSignalPollResults(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;
.end method

.method public getUsdCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getWpaDriverFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;
.end method

.method public abstract initialize()Z
.end method

.method public abstract initiateAnqpQuery(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
.end method

.method public abstract initiateHs20IconQuery(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract initiateTdlsDiscover(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract initiateTdlsSetup(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract initiateTdlsTeardown(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract initiateVenueUrlAnqpQuery(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract isInitializationComplete()Z
.end method

.method public abstract isInitializationStarted()Z
.end method

.method public isRsnOverridingSupported(Ljava/lang/String;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract reassociate(Ljava/lang/String;)Z
.end method

.method public abstract reconnect(Ljava/lang/String;)Z
.end method

.method public abstract registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z
.end method

.method public abstract registerDppCallback(Lcom/android/server/wifi/WifiNative$DppEventCallback;)V
.end method

.method public registerQosScsResponseCallback(Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;)V
    .registers 2

    .line 0
    return-void
.end method

.method public registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V
    .registers 2

    .line 0
    return-void
.end method

.method public abstract removeAllNetworks(Ljava/lang/String;)Z
.end method

.method public removeAllQosPolicies(Ljava/lang/String;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract removeDppUri(Ljava/lang/String;I)Z
.end method

.method public abstract removeNetworkCachedData(I)V
.end method

.method public abstract removeNetworkCachedDataIfNeeded(ILandroid/net/MacAddress;)V
.end method

.method public removeQosPolicyForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract removeRxFilter(Ljava/lang/String;I)Z
.end method

.method public resendMscs(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public abstract roamToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z
.end method

.method public abstract sendCurrentNetworkEapIdentityResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract sendCurrentNetworkEapSimGsmAuthFailure(Ljava/lang/String;)Z
.end method

.method public abstract sendCurrentNetworkEapSimGsmAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract sendCurrentNetworkEapSimUmtsAuthFailure(Ljava/lang/String;)Z
.end method

.method public abstract sendCurrentNetworkEapSimUmtsAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract sendCurrentNetworkEapSimUmtsAutsResponse(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public sendQosPolicyResponse(Ljava/lang/String;IZLjava/util/List;)Z
    .registers 5

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public sendUsdMessage(Ljava/lang/String;IILandroid/net/MacAddress;[B)Z
    .registers 6

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract setBtCoexistenceMode(Ljava/lang/String;I)Z
.end method

.method public abstract setBtCoexistenceScanModeEnabled(Ljava/lang/String;Z)Z
.end method

.method public abstract setConcurrencyPriority(Z)Z
.end method

.method public abstract setCountryCode(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract setCurrentNetworkBssid(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public setEapAnonymousIdentity(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 4

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract setExternalSim(Ljava/lang/String;Z)Z
.end method

.method public abstract setLogLevel(Z)Z
.end method

.method public abstract setMboCellularDataStatus(Ljava/lang/String;Z)Z
.end method

.method public setNetworkCentricQosPolicyFeatureEnabled(Ljava/lang/String;Z)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract setPowerSave(Ljava/lang/String;Z)Z
.end method

.method public abstract setSuspendModeEnabled(Ljava/lang/String;Z)Z
.end method

.method public abstract setupIface(Ljava/lang/String;)Z
.end method

.method public abstract startDaemon()Z
.end method

.method public abstract startDppConfiguratorInitiator(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[B)Z
.end method

.method public abstract startDppEnrolleeInitiator(Ljava/lang/String;II)Z
.end method

.method public abstract startDppEnrolleeResponder(Ljava/lang/String;I)Z
.end method

.method public abstract startRxFilter(Ljava/lang/String;)Z
.end method

.method public startUsdPublish(Ljava/lang/String;ILandroid/net/wifi/usd/PublishConfig;)Z
    .registers 4

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public startUsdSubscribe(Ljava/lang/String;ILandroid/net/wifi/usd/SubscribeConfig;)Z
    .registers 4

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract stopDppInitiator(Ljava/lang/String;)Z
.end method

.method public abstract stopDppResponder(Ljava/lang/String;I)Z
.end method

.method public abstract stopRxFilter(Ljava/lang/String;)Z
.end method

.method public abstract teardownIface(Ljava/lang/String;)Z
.end method

.method public abstract terminate()V
.end method

.method public abstract updateLinkedNetworks(Ljava/lang/String;ILjava/util/Map;)Z
.end method

.method public updateUsdPublish(Ljava/lang/String;I[B)V
    .registers 4

    .line 0
    return-void
.end method
