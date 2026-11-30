.class public interface abstract Lcom/android/server/wifi/ClientModeDefaults;
.super Ljava/lang/Object;
.source "ClientModeDefaults.java"

# interfaces
.implements Lcom/android/server/wifi/ClientMode;


# virtual methods
.method public blockNetwork(Landroid/net/wifi/BlockingOption;)V
    .registers 2

    .line 0
    return-void
.end method

.method public clearWifiConnectedNetworkScorer()V
    .registers 1

    .line 0
    return-void
.end method

.method public configureRoaming(Lcom/android/server/wifi/WifiNative$RoamingConfig;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public connectNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    const/4 p0, 0x2

    .line 54
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/util/ActionListenerWrapper;->sendFailure(I)V

    return-void
.end method

.method public disconnect()V
    .registers 1

    .line 0
    return-void
.end method

.method public disconnect(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public dumpIpClient(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 0
    return-void
.end method

.method public dumpWifiScoreReport(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 0
    return-void
.end method

.method public enableTdls(Ljava/lang/String;Z)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public enableTdlsWithRemoteIpAddress(Ljava/lang/String;Z)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 0
    return-void
.end method

.method public getConnectedBssid()Ljava/lang/String;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getConnectingBssid()Ljava/lang/String;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getConnectingWifiConfiguration()Landroid/net/wifi/WifiConfiguration;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getConnectionInfo()Landroid/net/wifi/WifiInfo;
    .registers 1

    .line 106
    new-instance p0, Landroid/net/wifi/WifiInfo;

    invoke-direct {p0}, Landroid/net/wifi/WifiInfo;-><init>()V

    return-object p0
.end method

.method public getCurrentNetwork()Landroid/net/Network;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeviceWiphyCapabilities()Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getFactoryMacAddress()Ljava/lang/String;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMaxSupportedConcurrentTdlsSessions()I
    .registers 1

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method public getMcastLockManagerFilterController()Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;
    .registers 2

    .line 194
    new-instance v0, Lcom/android/server/wifi/ClientModeDefaults$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/ClientModeDefaults$1;-><init>(Lcom/android/server/wifi/ClientModeDefaults;)V

    return-object v0
.end method

.method public getNumberOfEnabledTdlsSessions()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRxPktFates()Ljava/util/List;
    .registers 1

    .line 257
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public getTxPktFates()Ljava/util/List;
    .registers 1

    .line 253
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public isAffiliatedLinkBssid(Landroid/net/MacAddress;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isConnected()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isDisconnected()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public isIpProvisioningTimedOut()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isMlo()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isTdlsOperationCurrentlyAvailable()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public onBluetoothConnectionStateChanged()V
    .registers 1

    .line 0
    return-void
.end method

.method public onCellularConnectivityChanged(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public onDeviceMobilityStateUpdated(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public onIdleModeChanged(Z)V
    .registers 2

    .line 0
    return-void
.end method

.method public onNetworkSwitchAccepted(ILjava/lang/String;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onNetworkSwitchRejected(ILjava/lang/String;)V
    .registers 3

    .line 0
    return-void
.end method

.method public probeLink(Lcom/android/server/wifi/ClientMode$LinkProbeCallback;I)V
    .registers 3

    const/16 p0, 0x3e8

    .line 229
    invoke-interface {p1, p0}, Lcom/android/server/wifi/ClientMode$LinkProbeCallback;->onFailure(I)V

    return-void
.end method

.method public reassociate()V
    .registers 1

    .line 0
    return-void
.end method

.method public reconnect(Landroid/os/WorkSource;)V
    .registers 2

    .line 0
    return-void
.end method

.method public requestAnqp(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)Z
    .registers 4

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public requestIcon(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public requestVenueUrlAnqp(Ljava/lang/String;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public resetSimAuthNetworks(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public saveNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;)V
    .registers 5

    .line 60
    invoke-virtual {p2}, Lcom/android/server/wifi/util/ActionListenerWrapper;->sendSuccess()V

    return-void
.end method

.method public sendMessageToClientModeImpl(Landroid/os/Message;)V
    .registers 2

    .line 0
    return-void
.end method

.method public setCountryCode(Ljava/lang/String;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public setLinkLayerStatsPollingInterval(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public setLowLatencyMode(Z)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public setMboCellularDataStatus(Z)V
    .registers 2

    .line 0
    return-void
.end method

.method public setPowerSave(IZ)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public setRestrictedNetworkDebug(Z)V
    .registers 2

    .line 0
    return-void
.end method

.method public setShouldReduceNetworkScore(Z)V
    .registers 2

    .line 0
    return-void
.end method

.method public setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Z
    .registers 4

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public startConnectToNetwork(IILjava/lang/String;)V
    .registers 4

    .line 0
    return-void
.end method

.method public startRoamToNetwork(ILjava/lang/String;)V
    .registers 3

    .line 0
    return-void
.end method

.method public syncGetDhcpResultsParcelable()Lcom/android/wifi/x/android/net/DhcpResultsParcelable;
    .registers 1

    .line 118
    new-instance p0, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    invoke-direct {p0}, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;-><init>()V

    return-object p0
.end method

.method public syncQueryPasspointIcon(JLjava/lang/String;)Z
    .registers 4

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public syncStartSubscriptionProvisioning(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Z
    .registers 4

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public updateCapabilities()V
    .registers 1

    .line 0
    return-void
.end method
