.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;
.super Ljava/lang/Object;
.source "IWifiStaIface.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 21
    :cond_4
    const-string v1, "android.hardware.wifi@1.0::IWifiStaIface"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 23
    instance-of v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    if-eqz v3, :cond_13

    .line 24
    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    return-object v2

    .line 27
    :cond_13
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$Proxy;

    invoke-direct {v2, p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 30
    :try_start_18
    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :cond_21
    if-ge v4, v3, :cond_32

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    .line 31
    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_2f} :catch_32

    if-eqz v5, :cond_21

    return-object v2

    :catch_32
    :cond_32
    return-object v0
.end method


# virtual methods
.method public abstract configureRoaming(Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingConfig;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract enableLinkLayerStatsCollection(Z)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract enableNdOffload(Z)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract getApfPacketFilterCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getApfPacketFilterCapabilitiesCallback;)V
.end method

.method public abstract getBackgroundScanCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getBackgroundScanCapabilitiesCallback;)V
.end method

.method public abstract getCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getCapabilitiesCallback;)V
.end method

.method public abstract getDebugRxPacketFates(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getDebugRxPacketFatesCallback;)V
.end method

.method public abstract getDebugTxPacketFates(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getDebugTxPacketFatesCallback;)V
.end method

.method public abstract getLinkLayerStats(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getLinkLayerStatsCallback;)V
.end method

.method public abstract getRoamingCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getRoamingCapabilitiesCallback;)V
.end method

.method public abstract installApfPacketFilter(ILjava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
.end method

.method public abstract registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIfaceEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract setRoamingState(B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract startBackgroundScan(ILcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract startDebugPacketFateMonitoring()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract startRssiMonitoring(III)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract startSendingKeepAlivePackets(ILjava/util/ArrayList;S[B[BI)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract stopBackgroundScan(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract stopRssiMonitoring(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract stopSendingKeepAlivePackets(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method
