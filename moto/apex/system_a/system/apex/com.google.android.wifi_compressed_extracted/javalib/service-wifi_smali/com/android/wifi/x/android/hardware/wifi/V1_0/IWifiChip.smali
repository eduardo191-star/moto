.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;
.super Ljava/lang/Object;
.source "IWifiChip.java"

# interfaces
.implements Landroid/os/IHwInterface;


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 23
    :cond_4
    const-string v1, "android.hardware.wifi@1.0::IWifiChip"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 25
    instance-of v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    if-eqz v3, :cond_13

    .line 26
    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    return-object v2

    .line 29
    :cond_13
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$Proxy;

    invoke-direct {v2, p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 32
    :try_start_18
    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->interfaceChain()Ljava/util/ArrayList;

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

    .line 33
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
.method public abstract configureChip(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract createApIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createApIfaceCallback;)V
.end method

.method public abstract createNanIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createNanIfaceCallback;)V
.end method

.method public abstract createP2pIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createP2pIfaceCallback;)V
.end method

.method public abstract createRttController(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createRttControllerCallback;)V
.end method

.method public abstract createStaIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createStaIfaceCallback;)V
.end method

.method public abstract enableDebugErrorAlerts(Z)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract forceDumpToDebugRingBuffer(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract getApIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getApIfaceCallback;)V
.end method

.method public abstract getApIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getApIfaceNamesCallback;)V
.end method

.method public abstract getAvailableModes(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getAvailableModesCallback;)V
.end method

.method public abstract getCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getCapabilitiesCallback;)V
.end method

.method public abstract getDebugHostWakeReasonStats(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getDebugHostWakeReasonStatsCallback;)V
.end method

.method public abstract getDebugRingBuffersStatus(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getDebugRingBuffersStatusCallback;)V
.end method

.method public abstract getId(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getIdCallback;)V
.end method

.method public abstract getMode(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getModeCallback;)V
.end method

.method public abstract getNanIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getNanIfaceCallback;)V
.end method

.method public abstract getNanIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getNanIfaceNamesCallback;)V
.end method

.method public abstract getP2pIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getP2pIfaceCallback;)V
.end method

.method public abstract getP2pIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getP2pIfaceNamesCallback;)V
.end method

.method public abstract getStaIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getStaIfaceCallback;)V
.end method

.method public abstract getStaIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getStaIfaceNamesCallback;)V
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
.end method

.method public abstract registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract removeApIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract removeNanIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract removeP2pIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract removeStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract requestChipDebugInfo(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestChipDebugInfoCallback;)V
.end method

.method public abstract requestDriverDebugDump(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestDriverDebugDumpCallback;)V
.end method

.method public abstract requestFirmwareDebugDump(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestFirmwareDebugDumpCallback;)V
.end method

.method public abstract startLoggingToDebugRingBuffer(Ljava/lang/String;III)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract stopLoggingToDebugRingBuffer()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method
