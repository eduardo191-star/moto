.class public Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;
.super Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;
.source "RttCapabilitiesAdapter.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V
    .registers 5

    .line 59
    invoke-direct {p0, p2}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;-><init>(Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    .line 60
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->mContext:Landroid/content/Context;

    .line 61
    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_25

    .line 62
    new-instance p2, Lcom/android/ranging/rtt/backend/RttServiceImpl;

    const/4 v1, 0x2

    invoke-direct {p2, p1, v1}, Lcom/android/ranging/rtt/backend/RttServiceImpl;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    .line 63
    new-instance p2, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter$WifiAwareStateChangeReceiver;

    invoke-direct {p2, p0, v0}, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter$WifiAwareStateChangeReceiver;-><init>(Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter-IA;)V

    .line 64
    new-instance p0, Landroid/content/IntentFilter;

    const-string v0, "android.net.wifi.aware.action.WIFI_AWARE_STATE_CHANGED"

    invoke-direct {p0, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 65
    invoke-virtual {p1, p2, p0, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void

    .line 67
    :cond_25
    iput-object v0, p0, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    return-void
.end method

.method public static isSupported(Landroid/content/Context;)Z
    .registers 3

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.wifi.aware"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 51
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.wifi.rtt"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_26

    .line 52
    invoke-static {}, Lcom/android/server/ranging/RangingInjector;->getInstance()Lcom/android/server/ranging/RangingInjector;

    move-result-object p0

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->RTT:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {p0, v0}, Lcom/android/server/ranging/RangingInjector;->isRangingTechnologyEnabled(Lcom/android/server/ranging/RangingTechnology;)Z

    move-result p0

    if-eqz p0, :cond_26

    const/4 p0, 0x1

    return p0

    :cond_26
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getAvailability()I
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 75
    :cond_6
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttServiceImpl;->isAvailable()Z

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

    .line 43
    invoke-virtual {p0}, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->getCapabilities()Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getCapabilities()Landroid/ranging/wifi/rtt/RttRangingCapabilities;
    .registers 3

    .line 85
    invoke-virtual {p0}, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->getAvailability()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2f

    .line 86
    new-instance v0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;

    invoke-direct {v0}, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;-><init>()V

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    .line 87
    invoke-virtual {v1}, Lcom/android/ranging/rtt/backend/RttServiceImpl;->hasPeriodicRangingSupport()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->setPeriodicRangingHardwareFeature(Z)Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    .line 88
    invoke-virtual {v1}, Lcom/android/ranging/rtt/backend/RttServiceImpl;->getMaxSupportedBandwidth()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->setMaxSupportedBandwidth(I)Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttServiceImpl;

    .line 89
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttServiceImpl;->getMaxSupportedRxChains()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->setMaxSupportedRxChain(I)Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;

    move-result-object p0

    .line 90
    invoke-virtual {p0}, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->build()Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    move-result-object p0

    return-object p0

    :cond_2f
    const/4 p0, 0x0

    return-object p0
.end method
