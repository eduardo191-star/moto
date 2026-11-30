.class public Lcom/android/server/wifi/ScanOnlyModeImpl;
.super Ljava/lang/Object;
.source "ScanOnlyModeImpl.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeDefaults;


# instance fields
.field private final mId:J

.field private final mIfaceName:Ljava/lang/String;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public constructor <init>(JLcom/android/server/wifi/WifiNative;Ljava/lang/String;)V
    .registers 5

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-wide p1, p0, Lcom/android/server/wifi/ScanOnlyModeImpl;->mId:J

    .line 35
    iput-object p3, p0, Lcom/android/server/wifi/ScanOnlyModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 36
    iput-object p4, p0, Lcom/android/server/wifi/ScanOnlyModeImpl;->mIfaceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getSupportedFeaturesBitSet()Ljava/util/BitSet;
    .registers 2

    .line 46
    iget-object v0, p0, Lcom/android/server/wifi/ScanOnlyModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ScanOnlyModeImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->getSupportedFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object p0

    return-object p0
.end method

.method public isWifiStandardSupported(I)Z
    .registers 3

    .line 51
    iget-object v0, p0, Lcom/android/server/wifi/ScanOnlyModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/ScanOnlyModeImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiNative;->isWifiStandardSupported(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public setCountryCode(Ljava/lang/String;)Z
    .registers 2

    .line 56
    iget-object p0, p0, Lcom/android/server/wifi/ScanOnlyModeImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->setChipCountryCode(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScanOnlyModeImpl{id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/ScanOnlyModeImpl;->mId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " iface="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ScanOnlyModeImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
