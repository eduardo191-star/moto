.class public Lcom/android/server/ranging/wifipd/WifiPdConfig;
.super Ljava/lang/Object;
.source "WifiPdConfig.java"

# interfaces
.implements Lcom/android/server/ranging/session/ConfigurationManager$UnicastTechnologyConfig;


# instance fields
.field private final mDeviceRole:I

.field private final mPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

.field private final mPeerDevice:Landroid/ranging/RangingDevice;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method public constructor <init>(ILandroid/ranging/wifi/pd/WifiPdRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V
    .registers 5

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_7

    const/4 p1, 0x2

    goto :goto_8

    :cond_7
    const/4 p1, 0x1

    .line 51
    :goto_8
    iput p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfig;->mDeviceRole:I

    .line 52
    iput-object p2, p0, Lcom/android/server/ranging/wifipd/WifiPdConfig;->mPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 53
    iput-object p3, p0, Lcom/android/server/ranging/wifipd/WifiPdConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 54
    iput-object p4, p0, Lcom/android/server/ranging/wifipd/WifiPdConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    return-void
.end method


# virtual methods
.method public getDeviceRole()I
    .registers 1

    .line 79
    iget p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfig;->mDeviceRole:I

    return p0
.end method

.method public getPdRangingParams()Landroid/ranging/wifi/pd/WifiPdRangingParams;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfig;->mPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    return-object p0
.end method

.method public getPeerDevice()Landroid/ranging/RangingDevice;
    .registers 1

    .line 68
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    return-object p0
.end method

.method public getRangingInterval()Ljava/time/Duration;
    .registers 3

    .line 84
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfig;->mPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    invoke-virtual {p0}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getRangingUpdateRate()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_25

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1e

    const/4 v0, 0x3

    if-ne p0, v0, :cond_16

    const-wide/16 v0, 0x78

    .line 87
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 88
    :cond_16
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown update rate"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1e
    const-wide/16 v0, 0x258

    .line 86
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    :cond_25
    const-wide/16 v0, 0xf0

    .line 85
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public getSessionConfig()Landroid/ranging/SessionConfig;
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method public getTechnology()Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 74
    sget-object p0, Lcom/android/server/ranging/RangingTechnology;->WIFI_PD:Lcom/android/server/ranging/RangingTechnology;

    return-object p0
.end method
