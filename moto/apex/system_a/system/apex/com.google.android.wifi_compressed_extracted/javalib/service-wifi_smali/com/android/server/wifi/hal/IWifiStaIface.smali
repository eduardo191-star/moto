.class public interface abstract Lcom/android/server/wifi/hal/IWifiStaIface;
.super Ljava/lang/Object;
.source "IWifiStaIface.java"


# virtual methods
.method public abstract configureRoaming(Ljava/util/List;Ljava/util/List;)Z
.end method

.method public abstract enableLinkLayerStatsCollection(Z)Z
.end method

.method public abstract enableNdOffload(Z)Z
.end method

.method public abstract getApfPacketFilterCapabilities()Landroid/net/apf/ApfCapabilities;
.end method

.method public abstract getBackgroundScanCapabilities()Lcom/android/server/wifi/WifiNative$ScanCapabilities;
.end method

.method public abstract getCachedScanData()Landroid/net/wifi/WifiScanner$ScanData;
.end method

.method public abstract getCapabilities()Ljava/util/BitSet;
.end method

.method public abstract getDebugRxPacketFates()Ljava/util/List;
.end method

.method public abstract getDebugTxPacketFates()Ljava/util/List;
.end method

.method public abstract getFactoryMacAddress()Landroid/net/MacAddress;
.end method

.method public abstract getLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
.end method

.method public getStatsTwtSession(II)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getTwtCapabilities()Landroid/os/Bundle;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract installApfPacketFilter([B)Z
.end method

.method public abstract readApfPacketFilterData()[B
.end method

.method public abstract registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Z
.end method

.method public abstract setDtimMultiplier(I)Z
.end method

.method public abstract setMacAddress(Landroid/net/MacAddress;)Z
.end method

.method public abstract setRoamingMode(I)I
.end method

.method public abstract setRoamingState(I)I
.end method

.method public abstract setScanMode(Z)Z
.end method

.method public setupTwtSession(ILandroid/net/wifi/twt/TwtRequest;)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract startBackgroundScan(ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Z
.end method

.method public abstract startDebugPacketFateMonitoring()Z
.end method

.method public abstract startRssiMonitoring(III)Z
.end method

.method public abstract startSendingKeepAlivePackets(I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Z
.end method

.method public abstract stopBackgroundScan(I)Z
.end method

.method public abstract stopRssiMonitoring(I)Z
.end method

.method public abstract stopSendingKeepAlivePackets(I)Z
.end method

.method public tearDownTwtSession(II)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method
