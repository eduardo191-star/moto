.class public Lcom/android/server/ranging/rtt/RttStationConfigSelector;
.super Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;
.source "RttStationConfigSelector.java"


# static fields
.field public static RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap; = null

.field private static final TAG:Ljava/lang/String; = "RttStationConfigSelector"

.field private static sSupportedBands:I


# instance fields
.field private final mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

.field private final mRangingDevices:Ljava/util/Map;

.field private mSelectedConfig:Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method static bridge synthetic -$$Nest$fgetmOobConfig(Lcom/android/server/ranging/rtt/RttStationConfigSelector;)Landroid/ranging/oob/OobInitiatorRangingConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingDevices(Lcom/android/server/ranging/rtt/RttStationConfigSelector;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mRangingDevices:Ljava/util/Map;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;)V
    .registers 4

    .line 102
    invoke-direct {p0}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;-><init>()V

    const/4 p3, 0x0

    .line 68
    iput-object p3, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;

    .line 70
    new-instance p3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p3, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mRangingDevices:Ljava/util/Map;

    .line 103
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 104
    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    return-void
.end method

.method public static getLazyUpdateRate()V
    .registers 8

    const/4 v0, 0x1

    .line 166
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-wide/16 v2, 0x100

    invoke-static {v2, v3}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v2

    const/4 v0, 0x2

    .line 167
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-wide/16 v4, 0x2000

    invoke-static {v4, v5}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v4

    const/4 v0, 0x3

    .line 168
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-wide/16 v6, 0x80

    invoke-static {v6, v7}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v6

    .line 165
    invoke-static/range {v1 .. v6}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    return-void
.end method

.method public static isCapableOfConfig(Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p1, :cond_b

    .line 80
    sget-object p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Not capable of RTT station"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 83
    :cond_b
    invoke-virtual {p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->getNumSupportedBands()I

    move-result p1

    sput p1, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->sSupportedBands:I

    .line 84
    sget-object p1, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    if-nez p1, :cond_18

    .line 85
    invoke-static {}, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->getLazyUpdateRate()V

    .line 89
    :cond_18
    invoke-virtual {p0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object p0

    sget-object p1, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    .line 88
    invoke-static {p0, p1}, Lcom/android/server/ranging/common/ConfigurationUtils;->getUpdateRateFromDurationRange(Landroid/util/Range;Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)Ljava/util/Optional;

    move-result-object p0

    .line 89
    invoke-virtual {p0}, Ljava/util/Optional;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_30

    .line 91
    sget-object p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Not capable of configured ranging interval"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_30
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public addPeerCapabilities(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/packets/Capabilities;Lcom/android/server/ranging/oob/packets/DeviceType;)V
    .registers 4

    .line 0
    return-void
.end method

.method public selectLocalConfigs(Ljava/util/Set;)Ljava/util/Set;
    .registers 3

    .line 119
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;

    if-nez v0, :cond_b

    new-instance v0, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;-><init>(Lcom/android/server/ranging/rtt/RttStationConfigSelector;)V

    iput-object v0, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;

    .line 120
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;->getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public selectRemoteConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 3

    .line 127
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;

    if-nez v0, :cond_b

    new-instance v0, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;-><init>(Lcom/android/server/ranging/rtt/RttStationConfigSelector;)V

    iput-object v0, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;

    .line 128
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;->getPeerConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;

    move-result-object p0

    return-object p0
.end method
