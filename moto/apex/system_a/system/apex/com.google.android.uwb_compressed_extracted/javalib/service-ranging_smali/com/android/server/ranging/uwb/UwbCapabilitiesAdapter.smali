.class public Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;
.super Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;
.source "UwbCapabilitiesAdapter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UwbCapabilitiesAdapter"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mUwbService:Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V
    .registers 6

    .line 60
    invoke-direct {p0, p2}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;-><init>(Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    .line 61
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->mContext:Landroid/content/Context;

    .line 62
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_1b

    .line 63
    new-instance p2, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;

    sget-object v1, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->FEATURE_FLAGS:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    new-instance v2, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter$AvailabilityListener;

    invoke-direct {v2, p0, v0}, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter$AvailabilityListener;-><init>(Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter-IA;)V

    invoke-direct {p2, p1, v1, v2}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;-><init>(Landroid/content/Context;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;Lcom/android/ranging/uwb/backend/internal/UwbAvailabilityCallback;)V

    iput-object p2, p0, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->mUwbService:Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;

    return-void

    .line 68
    :cond_1b
    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->mUwbService:Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;

    return-void
.end method

.method private static convertCapabilities(Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;)Landroid/ranging/uwb/UwbRangingCapabilities;
    .registers 4

    .line 86
    new-instance v0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    invoke-direct {v0}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;-><init>()V

    .line 87
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->supportsDistance()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setSupportsDistance(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 89
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->supportsAzimuthalAngle()Z

    move-result v1

    .line 88
    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setSupportsAzimuthalAngle(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 91
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->supportsElevationAngle()Z

    move-result v1

    .line 90
    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setSupportsElevationAngle(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->supportsRangingIntervalReconfigure()Z

    move-result v1

    .line 92
    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setSupportsRangingIntervalReconfigure(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 95
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->getMinRangingInterval()I

    move-result v1

    int-to-long v1, v1

    .line 94
    invoke-static {v1, v2}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setMinRangingInterval(Ljava/time/Duration;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 97
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->getSupportedChannels()Ljava/util/List;

    move-result-object v1

    .line 96
    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setSupportedChannels(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 99
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->getSupportedNtfConfigs()Ljava/util/List;

    move-result-object v1

    .line 98
    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setSupportedNtfConfigs(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 101
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->getSupportedConfigIds()Ljava/util/List;

    move-result-object v1

    .line 100
    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setSupportedConfigIds(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 103
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->getSupportedSlotDurations()Ljava/util/List;

    move-result-object v1

    .line 102
    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setSupportedSlotDurations(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 105
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->getSupportedRangingUpdateRates()Ljava/util/List;

    move-result-object v1

    .line 104
    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setSupportedRangingUpdateRates(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 106
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->getSupportedPreambleIndexes()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setSupportedPreambleIndexes(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 108
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->hasBackgroundRangingSupport()Z

    move-result v1

    .line 107
    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setHasBackgroundRangingSupport(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 109
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setCountryCode(Ljava/lang/String;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object v0

    .line 110
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;->supportsDlTdoa()Z

    move-result p0

    invoke-virtual {v0, p0}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->setDlTdoaSupported(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;

    move-result-object p0

    .line 111
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->build()Landroid/ranging/uwb/UwbRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public static isSupported(Landroid/content/Context;)Z
    .registers 2

    .line 52
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.uwb"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 53
    invoke-static {}, Lcom/android/server/ranging/RangingInjector;->getInstance()Lcom/android/server/ranging/RangingInjector;

    move-result-object p0

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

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

    .line 74
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->mUwbService:Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 76
    :cond_6
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->isAvailable()Z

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
    invoke-virtual {p0}, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->getCapabilities()Landroid/ranging/uwb/UwbRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getCapabilities()Landroid/ranging/uwb/UwbRangingCapabilities;
    .registers 4

    .line 116
    invoke-virtual {p0}, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->getAvailability()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_26

    .line 118
    :try_start_7
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->mUwbService:Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;

    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbServiceImpl;->getRangingCapabilities()Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->convertCapabilities(Lcom/android/ranging/uwb/backend/internal/RangingCapabilities;)Landroid/ranging/uwb/UwbRangingCapabilities;

    move-result-object p0
    :try_end_11
    .catch Ljava/lang/IllegalStateException; {:try_start_7 .. :try_end_11} :catch_12

    return-object p0

    :catch_12
    move-exception p0

    .line 120
    sget-object v0, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to get capabilities from UWB backend "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method
