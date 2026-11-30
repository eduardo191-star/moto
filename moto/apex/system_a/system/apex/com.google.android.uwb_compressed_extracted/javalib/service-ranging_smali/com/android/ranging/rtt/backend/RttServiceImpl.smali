.class public Lcom/android/ranging/rtt/backend/RttServiceImpl;
.super Ljava/lang/Object;
.source "RttServiceImpl.java"

# interfaces
.implements Lcom/android/ranging/rtt/backend/RttService;


# static fields
.field private static final TAG:Ljava/lang/String; = "RttServiceImpl"


# instance fields
.field private mCharacteristics:Landroid/net/wifi/aware/Characteristics;

.field private final mContext:Landroid/content/Context;

.field private mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

.field private mWifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .registers 5

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mContext:Landroid/content/Context;

    const/4 v0, 0x4

    if-ne p2, v0, :cond_28

    .line 53
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.wifi.rtt"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 54
    const-class p2, Landroid/net/wifi/WifiManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mWifiManager:Landroid/net/wifi/WifiManager;

    if-nez p1, :cond_4a

    .line 56
    sget-object p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->TAG:Ljava/lang/String;

    const-string p1, "Failed to get WifiManager"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_28
    const/4 v0, 0x2

    if-ne p2, v0, :cond_4a

    .line 59
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const-string v0, "android.hardware.wifi.aware"

    invoke-virtual {p2, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4a

    .line 61
    const-class p2, Landroid/net/wifi/aware/WifiAwareManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/aware/WifiAwareManager;

    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    if-nez p1, :cond_4a

    .line 63
    sget-object p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->TAG:Ljava/lang/String;

    const-string p1, "Failed to get WifiAwareManager"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4a
    return-void
.end method


# virtual methods
.method public getCharacteristics()V
    .registers 2

    .line 102
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mCharacteristics:Landroid/net/wifi/aware/Characteristics;

    if-eqz v0, :cond_5

    return-void

    .line 105
    :cond_5
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    if-nez v0, :cond_11

    .line 106
    sget-object p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->TAG:Ljava/lang/String;

    const-string v0, "WifiAwareManager is null"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 110
    :cond_11
    :try_start_11
    invoke-virtual {v0}, Landroid/net/wifi/aware/WifiAwareManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v0

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mCharacteristics:Landroid/net/wifi/aware/Characteristics;
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_17} :catch_18

    return-void

    .line 112
    :catch_18
    sget-object p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->TAG:Ljava/lang/String;

    const-string v0, "Failed to get WifiAwareManager#characteristics"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getMaxSupportedBandwidth()I
    .registers 2

    .line 130
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttServiceImpl;->getCharacteristics()V

    .line 131
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mCharacteristics:Landroid/net/wifi/aware/Characteristics;

    if-nez p0, :cond_11

    .line 132
    sget-object p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->TAG:Ljava/lang/String;

    const-string v0, "Not able to get WiFi aware characteristics"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xff

    return p0

    .line 135
    :cond_11
    invoke-virtual {p0}, Landroid/net/wifi/aware/Characteristics;->getMaxSupportedRangingPacketBandwidth()I

    move-result p0

    return p0
.end method

.method public getMaxSupportedRxChains()I
    .registers 2

    .line 141
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttServiceImpl;->getCharacteristics()V

    .line 142
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mCharacteristics:Landroid/net/wifi/aware/Characteristics;

    if-nez p0, :cond_11

    .line 143
    sget-object p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->TAG:Ljava/lang/String;

    const-string v0, "Not able to get WiFi aware characteristics"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xff

    return p0

    .line 146
    :cond_11
    invoke-virtual {p0}, Landroid/net/wifi/aware/Characteristics;->getMaxSupportedRxChains()I

    move-result p0

    return p0
.end method

.method public getNumSupportedBands()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public getPublisher(Landroid/content/Context;)Lcom/android/ranging/rtt/backend/RttRangingDevice;
    .registers 3

    .line 70
    new-instance p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;

    sget-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->PUBLISHER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    invoke-direct {p0, p1, v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;-><init>(Landroid/content/Context;Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;)V

    return-object p0
.end method

.method public getStation(Landroid/content/Context;)Lcom/android/ranging/rtt/backend/RttRangingDevice;
    .registers 3

    .line 80
    new-instance p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;

    sget-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->STATION:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    invoke-direct {p0, p1, v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;-><init>(Landroid/content/Context;Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;)V

    return-object p0
.end method

.method public getSubscriber(Landroid/content/Context;)Lcom/android/ranging/rtt/backend/RttRangingDevice;
    .registers 3

    .line 75
    new-instance p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;

    sget-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->SUBSCRIBER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    invoke-direct {p0, p1, v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;-><init>(Landroid/content/Context;Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;)V

    return-object p0
.end method

.method public getSupportedSecurity()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public hasPeriodicRangingSupport()Z
    .registers 2

    .line 119
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttServiceImpl;->getCharacteristics()V

    .line 120
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mCharacteristics:Landroid/net/wifi/aware/Characteristics;

    if-nez p0, :cond_10

    .line 121
    sget-object p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->TAG:Ljava/lang/String;

    const-string v0, "Not able to get WiFi aware characteristics"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 124
    :cond_10
    invoke-virtual {p0}, Landroid/net/wifi/aware/Characteristics;->isPeriodicRangingSupported()Z

    move-result p0

    return p0
.end method

.method public isAvailable()Z
    .registers 2

    .line 85
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareManager;->isAvailable()Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x1

    return p0

    .line 86
    :cond_d
    :goto_d
    sget-object p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->TAG:Ljava/lang/String;

    const-string v0, "Wifi RTT unavailable"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public isWifiAvailable()Z
    .registers 2

    .line 94
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result p0

    if-nez p0, :cond_11

    .line 95
    sget-object p0, Lcom/android/ranging/rtt/backend/RttServiceImpl;->TAG:Ljava/lang/String;

    const-string v0, "Wifi is not enabled"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_11
    const/4 p0, 0x1

    return p0
.end method
