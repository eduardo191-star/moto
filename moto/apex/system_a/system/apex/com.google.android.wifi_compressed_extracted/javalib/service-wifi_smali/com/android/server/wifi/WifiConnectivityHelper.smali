.class public Lcom/android/server/wifi/WifiConnectivityHelper;
.super Ljava/lang/Object;
.source "WifiConnectivityHelper.java"


# static fields
.field public static INVALID_LIST_SIZE:I = -0x1


# instance fields
.field private mFirmwareRoamingSupported:Z

.field private mMaxNumAllowlistSsid:I

.field private mMaxNumBlocklistBssid:I

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiInjector;)V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mFirmwareRoamingSupported:Z

    .line 43
    sget v0, Lcom/android/server/wifi/WifiConnectivityHelper;->INVALID_LIST_SIZE:I

    iput v0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumBlocklistBssid:I

    .line 44
    iput v0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumAllowlistSsid:I

    .line 47
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 175
    const-string p1, "Dump of WifiConnectivityHelper"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 176
    const-string p1, "WifiConnectivityHelper - Log Begin ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 177
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mFirmwareRoamingSupported: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mFirmwareRoamingSupported:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 178
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mMaxNumBlocklistBssid: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumBlocklistBssid:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 179
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mMaxNumAllowlistSsid: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumAllowlistSsid:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 180
    const-string p0, "WifiConnectivityHelper - Log End ----"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public getFirmwareRoamingInfo()Z
    .registers 8

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mFirmwareRoamingSupported:Z

    .line 62
    sget v1, Lcom/android/server/wifi/WifiConnectivityHelper;->INVALID_LIST_SIZE:I

    iput v1, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumBlocklistBssid:I

    .line 63
    iput v1, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumAllowlistSsid:I

    .line 65
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 66
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v1

    .line 67
    invoke-interface {v1}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v2

    .line 68
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Firmware supported feature set: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WifiConnectivityHelper"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v3, 0x17

    .line 70
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_39

    .line 71
    const-string p0, "Firmware roaming is not supported"

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 75
    :cond_39
    invoke-interface {v1}, Lcom/android/server/wifi/ClientMode;->getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    move-result-object v1

    if-eqz v1, :cond_88

    .line 77
    iget v2, v1, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;->maxBlocklistSize:I

    const-string v5, " max num allowlist ssid="

    if-ltz v2, :cond_6c

    iget v6, v1, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;->maxAllowlistSize:I

    if-gez v6, :cond_4a

    goto :goto_6c

    .line 82
    :cond_4a
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mFirmwareRoamingSupported:Z

    .line 83
    iput v2, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumBlocklistBssid:I

    .line 84
    iput v6, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumAllowlistSsid:I

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Firmware roaming supported with capabilities: max num blocklist bssid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumBlocklistBssid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumAllowlistSsid:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 78
    :cond_6c
    :goto_6c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid firmware roaming capabilities: max num blocklist bssid="

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v1, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;->maxBlocklistSize:I

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;->maxAllowlistSize:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8d

    .line 91
    :cond_88
    const-string p0, "Failed to get firmware roaming capabilities"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_8d
    return v0
.end method

.method public getMaxNumAllowlistSsid()I
    .registers 2

    .line 126
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mFirmwareRoamingSupported:Z

    if-eqz v0, :cond_7

    .line 127
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumAllowlistSsid:I

    return p0

    .line 129
    :cond_7
    const-string p0, "WifiConnectivityHelper"

    const-string v0, "getMaxNumAllowlistSsid: Firmware roaming is not supported"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    sget p0, Lcom/android/server/wifi/WifiConnectivityHelper;->INVALID_LIST_SIZE:I

    return p0
.end method

.method public getMaxNumBlocklistBssid()I
    .registers 2

    .line 111
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mFirmwareRoamingSupported:Z

    if-eqz v0, :cond_7

    .line 112
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumBlocklistBssid:I

    return p0

    .line 114
    :cond_7
    const-string p0, "WifiConnectivityHelper"

    const-string v0, "getMaxNumBlocklistBssid: Firmware roaming is not supported"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    sget p0, Lcom/android/server/wifi/WifiConnectivityHelper;->INVALID_LIST_SIZE:I

    return p0
.end method

.method public isFirmwareRoamingSupported()Z
    .registers 1

    .line 101
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mFirmwareRoamingSupported:Z

    return p0
.end method

.method public setFirmwareRoamingConfiguration(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .registers 8

    .line 143
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mFirmwareRoamingSupported:Z

    const/4 v1, 0x0

    const-string v2, "WifiConnectivityHelper"

    if-nez v0, :cond_d

    .line 144
    const-string p0, "Firmware roaming is not supported"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_d
    if-eqz p1, :cond_69

    if-nez p2, :cond_12

    goto :goto_69

    .line 153
    :cond_12
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 154
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 156
    iget v4, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumBlocklistBssid:I

    if-gt v0, v4, :cond_3b

    iget v4, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumAllowlistSsid:I

    if-le v3, v4, :cond_23

    goto :goto_3b

    .line 163
    :cond_23
    new-instance v0, Lcom/android/server/wifi/WifiNative$RoamingConfig;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNative$RoamingConfig;-><init>()V

    .line 164
    iput-object p1, v0, Lcom/android/server/wifi/WifiNative$RoamingConfig;->blocklistBssids:Ljava/util/ArrayList;

    .line 165
    iput-object p2, v0, Lcom/android/server/wifi/WifiNative$RoamingConfig;->allowlistSsids:Ljava/util/ArrayList;

    .line 167
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    .line 168
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/android/server/wifi/ClientMode;->configureRoaming(Lcom/android/server/wifi/WifiNative$RoamingConfig;)Z

    move-result p0

    return p0

    .line 157
    :cond_3b
    :goto_3b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Invalid BSSID blocklist size "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " SSID allowlist size "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ". Max blocklist size: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumBlocklistBssid:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", max allowlist size: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityHelper;->mMaxNumAllowlistSsid:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 149
    :cond_69
    :goto_69
    const-string p0, "Invalid firmware roaming configuration settings"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method
