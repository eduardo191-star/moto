.class public Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;
.super Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;
.source "RttStationCapabilitiesAdapter.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V
    .registers 4

    .line 57
    invoke-direct {p0, p2}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;-><init>(Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    .line 58
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->mContext:Landroid/content/Context;

    .line 59
    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_14

    .line 60
    new-instance p2, Lcom/android/ranging/rtt/backend/RttServiceImpl;

    const/4 v0, 0x4

    invoke-direct {p2, p1, v0}, Lcom/android/ranging/rtt/backend/RttServiceImpl;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    return-void

    :cond_14
    const/4 p1, 0x0

    .line 62
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    return-void
.end method

.method public static isSupported(Landroid/content/Context;)Z
    .registers 2

    .line 48
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.wifi.rtt"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 49
    invoke-static {}, Lcom/android/server/ranging/RangingInjector;->getInstance()Lcom/android/server/ranging/RangingInjector;

    move-result-object p0

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->RTT_STATION:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {p0, v0}, Lcom/android/server/ranging/RangingInjector;->isRangingTechnologyEnabled(Lcom/android/server/ranging/RangingTechnology;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getAvailability()I
    .registers 1

    .line 68
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 70
    :cond_6
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttServiceImpl;->isWifiAvailable()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x3

    return p0

    :cond_e
    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic getCapabilities()Landroid/ranging/RangingCapabilities$TechnologyCapabilities;
    .registers 1

    .line 40
    invoke-virtual {p0}, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->getCapabilities()Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getCapabilities()Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
    .registers 3

    .line 80
    invoke-virtual {p0}, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->getAvailability()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_25

    .line 81
    new-instance v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;

    invoke-direct {v0}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;-><init>()V

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    .line 82
    invoke-virtual {v1}, Lcom/android/ranging/rtt/backend/RttServiceImpl;->getNumSupportedBands()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->setNumSupportedBands(I)Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    .line 83
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttServiceImpl;->getSupportedSecurity()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->setSupportedSecurity(I)Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;

    move-result-object p0

    .line 84
    invoke-virtual {p0}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->build()Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    move-result-object p0

    return-object p0

    :cond_25
    const/4 p0, 0x0

    return-object p0
.end method
