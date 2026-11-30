.class public Lcom/android/server/ranging/rtt/RttConfigSelector;
.super Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;
.source "RttConfigSelector.java"


# static fields
.field public static RTT_SUFFIX_SIZE:I = 0x6

.field public static RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap; = null

.field private static final TAG:Ljava/lang/String; = "RttConfigSelector"

.field private static sLocalPeriodicRangingSupport:Z = false


# instance fields
.field private final mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

.field private final mRangingDevices:Ljava/util/Map;

.field private mSelectedConfig:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method static bridge synthetic -$$Nest$fgetmOobConfig(Lcom/android/server/ranging/rtt/RttConfigSelector;)Landroid/ranging/oob/OobInitiatorRangingConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingDevices(Lcom/android/server/ranging/rtt/RttConfigSelector;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mRangingDevices:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/rtt/RttConfigSelector;)Landroid/ranging/SessionConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/rtt/RttRangingCapabilities;)V
    .registers 4

    .line 103
    invoke-direct {p0}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;-><init>()V

    .line 69
    new-instance p3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p3, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mRangingDevices:Ljava/util/Map;

    const/4 p3, 0x0

    .line 73
    iput-object p3, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    .line 104
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 105
    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    return-void
.end method

.method public static getLazyUpdateRate()V
    .registers 12

    const/4 v0, 0x3

    .line 203
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v0, 0x2

    .line 202
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v0, 0x1

    .line 201
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 199
    sget-boolean v0, Lcom/android/server/ranging/rtt/RttConfigSelector;->sLocalPeriodicRangingSupport:Z

    const-wide/16 v6, 0x2000

    const-wide/16 v8, 0x100

    if-eqz v0, :cond_2c

    .line 201
    invoke-static {v8, v9}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v2

    .line 202
    invoke-static {v6, v7}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v4

    const-wide/16 v6, 0x80

    .line 203
    invoke-static {v6, v7}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v6

    .line 200
    invoke-static/range {v1 .. v6}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/rtt/RttConfigSelector;->RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    return-void

    :cond_2c
    const-wide/16 v10, 0x200

    .line 206
    invoke-static {v10, v11}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v2

    .line 207
    invoke-static {v6, v7}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v4

    .line 208
    invoke-static {v8, v9}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v6

    .line 205
    invoke-static/range {v1 .. v6}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/rtt/RttConfigSelector;->RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    return-void
.end method

.method private static getServiceName(Landroid/ranging/RangingDevice;)Ljava/lang/String;
    .registers 3

    .line 213
    invoke-virtual {p0}, Landroid/ranging/RangingDevice;->getUuid()Ljava/util/UUID;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "-"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    sget v1, Lcom/android/server/ranging/rtt/RttConfigSelector;->RTT_SUFFIX_SIZE:I

    .line 214
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "rtt_ranging"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isCapableOfConfig(Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/rtt/RttRangingCapabilities;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p1, :cond_b

    .line 80
    sget-object p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Not capable of RTT"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 84
    :cond_b
    invoke-virtual {p1}, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->hasPeriodicRangingHardwareFeature()Z

    move-result p1

    sput-boolean p1, Lcom/android/server/ranging/rtt/RttConfigSelector;->sLocalPeriodicRangingSupport:Z

    .line 85
    sget-object p1, Lcom/android/server/ranging/rtt/RttConfigSelector;->RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    if-nez p1, :cond_18

    .line 86
    invoke-static {}, Lcom/android/server/ranging/rtt/RttConfigSelector;->getLazyUpdateRate()V

    .line 90
    :cond_18
    invoke-virtual {p0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object p0

    sget-object p1, Lcom/android/server/ranging/rtt/RttConfigSelector;->RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    .line 89
    invoke-static {p0, p1}, Lcom/android/server/ranging/common/ConfigurationUtils;->getUpdateRateFromDurationRange(Landroid/util/Range;Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)Ljava/util/Optional;

    move-result-object p0

    .line 90
    invoke-virtual {p0}, Ljava/util/Optional;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_30

    .line 92
    sget-object p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Not capable of configured ranging interval"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_30
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public addPeerCapabilities(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/packets/Capabilities;Lcom/android/server/ranging/oob/packets/DeviceType;)V
    .registers 8

    .line 114
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p3, 0x0

    invoke-static {p2, p3}, Lcom/android/server/ranging/rtt/RttConfigSelector$$ExternalSyntheticTypeSwitchClass0;->switchDispatch(Ljava/lang/Object;I)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_30

    if-ne v0, v1, :cond_2a

    .line 121
    check-cast p2, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mRangingDevices:Ljava/util/Map;

    new-instance v0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;

    .line 123
    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttConfigSelector;->getServiceName(Landroid/ranging/RangingDevice;)Ljava/lang/String;

    move-result-object v2

    sget-boolean v3, Lcom/android/server/ranging/rtt/RttConfigSelector;->sLocalPeriodicRangingSupport:Z

    if-eqz v3, :cond_22

    .line 124
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->getPeriodic()Z

    move-result p2

    if-eqz p2, :cond_22

    move p3, v1

    :cond_22
    const/4 p2, 0x2

    invoke-direct {v0, v2, p3, p2}, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;-><init>(Ljava/lang/String;ZI)V

    .line 121
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 126
    :cond_2a
    const-string p0, " expected Wifi RTT capabilities but got "

    invoke-static {p1, p0, p2}, Lcom/android/server/ranging/cs/CsConfigSelector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 115
    :cond_30
    check-cast p2, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mRangingDevices:Ljava/util/Map;

    new-instance v0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;

    .line 117
    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttConfigSelector;->getServiceName(Landroid/ranging/RangingDevice;)Ljava/lang/String;

    move-result-object v2

    sget-boolean v3, Lcom/android/server/ranging/rtt/RttConfigSelector;->sLocalPeriodicRangingSupport:Z

    if-eqz v3, :cond_45

    .line 118
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->getPeriodic()Z

    move-result p2

    if-eqz p2, :cond_45

    move p3, v1

    :cond_45
    invoke-direct {v0, v2, p3, v1}, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;-><init>(Ljava/lang/String;ZI)V

    .line 115
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public selectLocalConfigs(Ljava/util/Set;)Ljava/util/Set;
    .registers 3

    .line 137
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    if-nez v0, :cond_b

    new-instance v0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;-><init>(Lcom/android/server/ranging/rtt/RttConfigSelector;)V

    iput-object v0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    .line 138
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;->getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public selectRemoteConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 3

    .line 145
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    if-nez v0, :cond_b

    new-instance v0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;-><init>(Lcom/android/server/ranging/rtt/RttConfigSelector;)V

    iput-object v0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    .line 146
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;->getPeerConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;

    move-result-object p0

    return-object p0
.end method
