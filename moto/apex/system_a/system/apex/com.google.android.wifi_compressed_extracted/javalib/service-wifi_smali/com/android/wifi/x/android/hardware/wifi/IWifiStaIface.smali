.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;
.super Ljava/lang/Object;
.source "IWifiStaIface.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 2271
    const-string v2, "android$hardware$wifi$IWifiStaIface"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract configureRoaming(Lcom/android/wifi/x/android/hardware/wifi/StaRoamingConfig;)V
.end method

.method public abstract enableLinkLayerStatsCollection(Z)V
.end method

.method public abstract enableNdOffload(Z)V
.end method

.method public abstract getApfPacketFilterCapabilities()Lcom/android/wifi/x/android/hardware/wifi/StaApfPacketFilterCapabilities;
.end method

.method public abstract getBackgroundScanCapabilities()Lcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanCapabilities;
.end method

.method public abstract getCachedScanData()Lcom/android/wifi/x/android/hardware/wifi/CachedScanData;
.end method

.method public abstract getDebugRxPacketFates()[Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;
.end method

.method public abstract getDebugTxPacketFates()[Lcom/android/wifi/x/android/hardware/wifi/WifiDebugTxPacketFateReport;
.end method

.method public abstract getFactoryMacAddress()[B
.end method

.method public abstract getFeatureSet()I
.end method

.method public abstract getLinkLayerStats()Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getRoamingCapabilities()Lcom/android/wifi/x/android/hardware/wifi/StaRoamingCapabilities;
.end method

.method public abstract installApfPacketFilter([B)V
.end method

.method public abstract readApfPacketFilterData()[B
.end method

.method public abstract registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback;)V
.end method

.method public abstract setDtimMultiplier(I)V
.end method

.method public abstract setMacAddress([B)V
.end method

.method public abstract setRoamingState(B)V
.end method

.method public abstract setScanMode(Z)V
.end method

.method public abstract startBackgroundScan(ILcom/android/wifi/x/android/hardware/wifi/StaBackgroundScanParameters;)V
.end method

.method public abstract startDebugPacketFateMonitoring()V
.end method

.method public abstract startRssiMonitoring(III)V
.end method

.method public abstract startSendingKeepAlivePackets(I[BC[B[BI)V
.end method

.method public abstract stopBackgroundScan(I)V
.end method

.method public abstract stopRssiMonitoring(I)V
.end method

.method public abstract stopSendingKeepAlivePackets(I)V
.end method

.method public abstract twtGetCapabilities()Lcom/android/wifi/x/android/hardware/wifi/TwtCapabilities;
.end method

.method public abstract twtSessionGetStats(II)V
.end method

.method public abstract twtSessionSetup(ILcom/android/wifi/x/android/hardware/wifi/TwtRequest;)V
.end method

.method public abstract twtSessionTeardown(II)V
.end method
