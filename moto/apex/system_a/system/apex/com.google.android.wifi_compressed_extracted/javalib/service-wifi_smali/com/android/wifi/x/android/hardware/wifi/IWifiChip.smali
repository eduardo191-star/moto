.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;
.super Ljava/lang/Object;
.source "IWifiChip.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 3194
    const-string v2, "android$hardware$wifi$IWifiChip"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract configureChip(I)V
.end method

.method public abstract createApIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
.end method

.method public abstract createApOrBridgedApIface(I[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
.end method

.method public abstract createApOrBridgedApIfaceWithParams(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ApIfaceParams;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
.end method

.method public abstract createBridgedApIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
.end method

.method public abstract createNanIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;
.end method

.method public abstract createP2pIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;
.end method

.method public abstract createRttController(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;)Lcom/android/wifi/x/android/hardware/wifi/IWifiRttController;
.end method

.method public abstract createStaIface()Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;
.end method

.method public abstract enableDebugErrorAlerts(Z)V
.end method

.method public abstract enableStaChannelForPeerNetwork(I)V
.end method

.method public abstract flushRingBufferToFile()V
.end method

.method public abstract forceDumpToDebugRingBuffer(Ljava/lang/String;)V
.end method

.method public abstract getApIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiApIface;
.end method

.method public abstract getApIfaceNames()[Ljava/lang/String;
.end method

.method public abstract getAvailableModes()[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;
.end method

.method public abstract getDebugHostWakeReasonStats()Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;
.end method

.method public abstract getDebugRingBuffersStatus()[Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;
.end method

.method public abstract getFeatureSet()I
.end method

.method public abstract getId()I
.end method

.method public abstract getMode()I
.end method

.method public abstract getNanIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;
.end method

.method public abstract getNanIfaceNames()[Ljava/lang/String;
.end method

.method public abstract getP2pIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiP2pIface;
.end method

.method public abstract getP2pIfaceNames()[Ljava/lang/String;
.end method

.method public abstract getStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;
.end method

.method public abstract getStaIfaceNames()[Ljava/lang/String;
.end method

.method public abstract getSupportedRadioCombinations()[Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;
.end method

.method public abstract getUsableChannels(III)[Lcom/android/wifi/x/android/hardware/wifi/WifiUsableChannel;
.end method

.method public abstract getWifiChipCapabilities()Lcom/android/wifi/x/android/hardware/wifi/WifiChipCapabilities;
.end method

.method public abstract registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback;)V
.end method

.method public abstract removeApIface(Ljava/lang/String;)V
.end method

.method public abstract removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract removeNanIface(Ljava/lang/String;)V
.end method

.method public abstract removeP2pIface(Ljava/lang/String;)V
.end method

.method public abstract removeStaIface(Ljava/lang/String;)V
.end method

.method public abstract requestChipDebugInfo()Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;
.end method

.method public abstract requestDriverDebugDump()[B
.end method

.method public abstract requestFirmwareDebugDump()[B
.end method

.method public abstract resetTxPowerScenario()V
.end method

.method public abstract selectTxPowerScenario(I)V
.end method

.method public abstract setAfcChannelAllowance(Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;)V
.end method

.method public abstract setCoexUnsafeChannels([Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$CoexUnsafeChannel;I)V
.end method

.method public abstract setCountryCode([B)V
.end method

.method public abstract setLatencyMode(I)V
.end method

.method public abstract setMloMode(I)V
.end method

.method public abstract setMultiStaPrimaryConnection(Ljava/lang/String;)V
.end method

.method public abstract setMultiStaUseCase(B)V
.end method

.method public abstract setVoipMode(I)V
.end method

.method public abstract startLoggingToDebugRingBuffer(Ljava/lang/String;III)V
.end method

.method public abstract stopLoggingToDebugRingBuffer()V
.end method

.method public abstract triggerSubsystemRestart()V
.end method
