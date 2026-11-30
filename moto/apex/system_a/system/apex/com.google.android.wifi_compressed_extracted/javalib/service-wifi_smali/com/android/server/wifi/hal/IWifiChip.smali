.class public interface abstract Lcom/android/server/wifi/hal/IWifiChip;
.super Ljava/lang/Object;
.source "IWifiChip.java"


# virtual methods
.method public abstract configureChip(I)Z
.end method

.method public abstract createApIface(Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;
.end method

.method public abstract createBridgedApIface(Ljava/util/List;Z)Lcom/android/server/wifi/hal/WifiApIface;
.end method

.method public abstract createNanIface()Lcom/android/server/wifi/hal/WifiNanIface;
.end method

.method public abstract createP2pIface()Lcom/android/server/wifi/hal/WifiP2pIface;
.end method

.method public abstract createRttController()Lcom/android/server/wifi/hal/WifiRttController;
.end method

.method public abstract createStaIface()Lcom/android/server/wifi/hal/WifiStaIface;
.end method

.method public abstract enableDebugErrorAlerts(Z)Z
.end method

.method public abstract enableStaChannelForPeerNetwork(ZZ)Z
.end method

.method public abstract flushRingBufferToFile()Z
.end method

.method public abstract forceDumpToDebugRingBuffer(Ljava/lang/String;)Z
.end method

.method public abstract getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
.end method

.method public abstract getApIfaceNames()Ljava/util/List;
.end method

.method public abstract getAvailableModes()Ljava/util/List;
.end method

.method public abstract getCapabilitiesAfterIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;
.end method

.method public abstract getCapabilitiesBeforeIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;
.end method

.method public abstract getDebugHostWakeReasonStats()Lcom/android/server/wifi/WlanWakeReasonAndCounts;
.end method

.method public abstract getDebugRingBuffersStatus()Ljava/util/List;
.end method

.method public abstract getId()I
.end method

.method public abstract getMode()Lcom/android/server/wifi/hal/WifiChip$Response;
.end method

.method public abstract getNanIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
.end method

.method public abstract getNanIfaceNames()Ljava/util/List;
.end method

.method public abstract getP2pIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
.end method

.method public abstract getP2pIfaceNames()Ljava/util/List;
.end method

.method public abstract getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
.end method

.method public abstract getStaIfaceNames()Ljava/util/List;
.end method

.method public abstract getSupportedRadioCombinations()Ljava/util/List;
.end method

.method public abstract getUsableChannels(III)Ljava/util/List;
.end method

.method public abstract getWifiChipCapabilities()Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;
.end method

.method public abstract registerCallback(Lcom/android/server/wifi/hal/WifiChip$Callback;)Z
.end method

.method public abstract removeApIface(Ljava/lang/String;)Z
.end method

.method public abstract removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract removeNanIface(Ljava/lang/String;)Z
.end method

.method public abstract removeP2pIface(Ljava/lang/String;)Z
.end method

.method public abstract removeStaIface(Ljava/lang/String;)Z
.end method

.method public abstract requestChipDebugInfo()Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;
.end method

.method public abstract requestDriverDebugDump()[B
.end method

.method public abstract requestFirmwareDebugDump()[B
.end method

.method public abstract selectTxPowerScenario(Lcom/android/server/wifi/SarInfo;)Z
.end method

.method public abstract setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z
.end method

.method public abstract setCoexUnsafeChannels(Ljava/util/List;I)Z
.end method

.method public abstract setCountryCode([B)Z
.end method

.method public abstract setLowLatencyMode(Z)Z
.end method

.method public abstract setMloMode(I)I
.end method

.method public abstract setMultiStaPrimaryConnection(Ljava/lang/String;)Z
.end method

.method public abstract setMultiStaUseCase(I)Z
.end method

.method public setVoipMode(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract startLoggingToDebugRingBuffer(Ljava/lang/String;III)Z
.end method

.method public abstract stopLoggingToDebugRingBuffer()Z
.end method

.method public abstract triggerSubsystemRestart()Z
.end method
