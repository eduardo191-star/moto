.class public interface abstract Lcom/android/server/wifi/ClientMode;
.super Ljava/lang/Object;
.source "ClientMode.java"


# virtual methods
.method public abstract blockNetwork(Landroid/net/wifi/BlockingOption;)V
.end method

.method public abstract clearWifiConnectedNetworkScorer()V
.end method

.method public abstract configureRoaming(Lcom/android/server/wifi/WifiNative$RoamingConfig;)Z
.end method

.method public abstract connectNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract disconnect()V
.end method

.method public abstract disconnect(I)V
.end method

.method public abstract dumpIpClient(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
.end method

.method public abstract dumpWifiScoreReport(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
.end method

.method public abstract enableTdls(Ljava/lang/String;Z)Z
.end method

.method public abstract enableTdlsWithRemoteIpAddress(Ljava/lang/String;Z)Z
.end method

.method public abstract enableVerboseLogging(Z)V
.end method

.method public abstract getConnectedBssid()Ljava/lang/String;
.end method

.method public abstract getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;
.end method

.method public abstract getConnectingBssid()Ljava/lang/String;
.end method

.method public abstract getConnectingWifiConfiguration()Landroid/net/wifi/WifiConfiguration;
.end method

.method public abstract getConnectionInfo()Landroid/net/wifi/WifiInfo;
.end method

.method public abstract getCurrentNetwork()Landroid/net/Network;
.end method

.method public abstract getDeviceWiphyCapabilities()Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;
.end method

.method public abstract getFactoryMacAddress()Ljava/lang/String;
.end method

.method public abstract getMaxSupportedConcurrentTdlsSessions()I
.end method

.method public abstract getMcastLockManagerFilterController()Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;
.end method

.method public abstract getNumberOfEnabledTdlsSessions()I
.end method

.method public abstract getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
.end method

.method public abstract getRxPktFates()Ljava/util/List;
.end method

.method public getSupportedFeatures()J
    .registers 3

    .line 167
    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/GeneralUtil;->bitsetToLong(Ljava/util/BitSet;)J

    move-result-wide v0

    return-wide v0
.end method

.method public abstract getSupportedFeaturesBitSet()Ljava/util/BitSet;
.end method

.method public abstract getTxPktFates()Ljava/util/List;
.end method

.method public abstract getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;
.end method

.method public abstract isAffiliatedLinkBssid(Landroid/net/MacAddress;)Z
.end method

.method public abstract isConnected()Z
.end method

.method public abstract isDisconnected()Z
.end method

.method public abstract isIpProvisioningTimedOut()Z
.end method

.method public abstract isMlo()Z
.end method

.method public abstract isTdlsOperationCurrentlyAvailable()Z
.end method

.method public abstract isWifiStandardSupported(I)Z
.end method

.method public abstract onBluetoothConnectionStateChanged()V
.end method

.method public abstract onCellularConnectivityChanged(I)V
.end method

.method public abstract onDeviceMobilityStateUpdated(I)V
.end method

.method public abstract onIdleModeChanged(Z)V
.end method

.method public abstract onNetworkSwitchAccepted(ILjava/lang/String;)V
.end method

.method public abstract onNetworkSwitchRejected(ILjava/lang/String;)V
.end method

.method public abstract probeLink(Lcom/android/server/wifi/ClientMode$LinkProbeCallback;I)V
.end method

.method public abstract reassociate()V
.end method

.method public abstract reconnect(Landroid/os/WorkSource;)V
.end method

.method public abstract requestAnqp(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)Z
.end method

.method public abstract requestIcon(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract requestVenueUrlAnqp(Ljava/lang/String;)Z
.end method

.method public abstract resetSimAuthNetworks(I)V
.end method

.method public abstract saveNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;)V
.end method

.method public abstract sendMessageToClientModeImpl(Landroid/os/Message;)V
.end method

.method public abstract setCountryCode(Ljava/lang/String;)Z
.end method

.method public abstract setLinkLayerStatsPollingInterval(I)V
.end method

.method public abstract setLowLatencyMode(Z)Z
.end method

.method public abstract setMboCellularDataStatus(Z)V
.end method

.method public abstract setPowerSave(IZ)Z
.end method

.method public abstract setRestrictedNetworkDebug(Z)V
.end method

.method public abstract setShouldReduceNetworkScore(Z)V
.end method

.method public abstract setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Z
.end method

.method public abstract startConnectToNetwork(IILjava/lang/String;)V
.end method

.method public abstract startRoamToNetwork(ILjava/lang/String;)V
.end method

.method public abstract syncGetDhcpResultsParcelable()Lcom/android/wifi/x/android/net/DhcpResultsParcelable;
.end method

.method public abstract syncQueryPasspointIcon(JLjava/lang/String;)Z
.end method

.method public abstract syncStartSubscriptionProvisioning(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Z
.end method

.method public abstract updateCapabilities()V
.end method
