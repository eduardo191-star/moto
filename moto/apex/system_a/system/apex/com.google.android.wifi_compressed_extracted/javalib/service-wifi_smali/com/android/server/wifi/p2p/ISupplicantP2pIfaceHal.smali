.class interface abstract Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;
.super Ljava/lang/Object;
.source "ISupplicantP2pIfaceHal.java"


# virtual methods
.method public abstract authorizeConnectRequestOnGroupOwner(Landroid/net/wifi/p2p/WifiP2pConfig;Ljava/lang/String;)Z
.end method

.method public abstract cancelConnect()Z
.end method

.method public abstract cancelServiceDiscovery(Ljava/lang/String;)Z
.end method

.method public abstract configureEapolIpAddressAllocationParams(IIII)Z
.end method

.method public abstract configureExtListen(ZIILandroid/net/wifi/p2p/WifiP2pExtListenParams;)Z
.end method

.method public abstract connect(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Ljava/lang/String;
.end method

.method public deregisterDeathHandler()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public abstract enableWfd(Z)Z
.end method

.method public abstract find(I)Z
.end method

.method public abstract find(III)Z
.end method

.method public findWithParams(Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;I)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract flush()Z
.end method

.method public abstract getClientList(I)Ljava/lang/String;
.end method

.method public abstract getDeviceAddress()Ljava/lang/String;
.end method

.method public abstract getDirInfo()Landroid/net/wifi/p2p/WifiP2pDirInfo;
.end method

.method public abstract getGroupCapability(Ljava/lang/String;)I
.end method

.method public abstract getNfcHandoverRequest()Ljava/lang/String;
.end method

.method public abstract getNfcHandoverSelect()Ljava/lang/String;
.end method

.method public abstract getSsid(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract groupAdd(IZZ)Z
.end method

.method public abstract groupAdd(Ljava/lang/String;Ljava/lang/String;IZILjava/lang/String;Z)Z
.end method

.method public abstract groupRemove(Ljava/lang/String;)Z
.end method

.method public abstract initialize()Z
.end method

.method public abstract initiatorReportNfcHandover(Ljava/lang/String;)Z
.end method

.method public abstract invite(Landroid/net/wifi/p2p/WifiP2pGroup;Ljava/lang/String;)Z
.end method

.method public abstract isInitializationComplete()Z
.end method

.method public abstract isInitializationStarted()Z
.end method

.method public abstract loadGroups(Landroid/net/wifi/p2p/WifiP2pGroupList;)Z
.end method

.method public abstract provisionDiscovery(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
.end method

.method public registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public abstract reinvoke(ILjava/lang/String;I)Z
.end method

.method public abstract reject(Ljava/lang/String;)Z
.end method

.method public abstract removeClient(Ljava/lang/String;Z)Z
.end method

.method public abstract removeNetwork(I)Z
.end method

.method public abstract requestServiceDiscovery(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract responderReportNfcHandover(Ljava/lang/String;)Z
.end method

.method public abstract saveConfig()Z
.end method

.method public abstract serviceAdd(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z
.end method

.method public abstract serviceFlush()Z
.end method

.method public abstract serviceRemove(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z
.end method

.method public abstract setClientList(ILjava/lang/String;)Z
.end method

.method public abstract setGroupIdle(Ljava/lang/String;I)Z
.end method

.method public abstract setListenChannel(I)Z
.end method

.method public abstract setLogLevel(ZZ)Z
.end method

.method public abstract setMacRandomization(Z)Z
.end method

.method public abstract setMiracastMode(I)Z
.end method

.method public abstract setOperatingChannel(ILjava/util/List;)Z
.end method

.method public abstract setPowerSave(Ljava/lang/String;Z)Z
.end method

.method public abstract setSsidPostfix(Ljava/lang/String;)Z
.end method

.method public abstract setVendorElements(Ljava/util/Set;)Z
.end method

.method public abstract setWfdDeviceInfo(Ljava/lang/String;)Z
.end method

.method public abstract setWfdR2DeviceInfo(Ljava/lang/String;)Z
.end method

.method public abstract setWpsConfigMethods(Ljava/lang/String;)Z
.end method

.method public abstract setWpsDeviceName(Ljava/lang/String;)Z
.end method

.method public abstract setWpsDeviceType(Ljava/lang/String;)Z
.end method

.method public abstract setupIface(Ljava/lang/String;I)Z
.end method

.method public abstract startUsdBasedServiceAdvertisement(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;I)I
.end method

.method public abstract startUsdBasedServiceDiscovery(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;I)I
.end method

.method public abstract startWpsPbc(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract startWpsPinDisplay(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract startWpsPinKeypad(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract stopFind()Z
.end method

.method public abstract stopUsdBasedServiceAdvertisement(I)V
.end method

.method public abstract stopUsdBasedServiceDiscovery(I)V
.end method

.method public abstract teardownIface(Ljava/lang/String;)Z
.end method

.method public terminate()V
    .registers 1

    .line 0
    return-void
.end method

.method public abstract validateDirInfo(Landroid/net/wifi/p2p/WifiP2pDirInfo;)I
.end method
