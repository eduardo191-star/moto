.class public Lcom/android/server/ranging/uwb/UwbConfigSelector;
.super Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;
.source "UwbConfigSelector.java"


# static fields
.field private static final HPRF_INDEXES:Ljava/util/Set;

.field private static final TAG:Ljava/lang/String; = "UwbConfigSelector"


# instance fields
.field private final mChannels:Ljava/util/Set;

.field private final mConfigIds:Ljava/util/Set;

.field private final mCountryCode:Ljava/lang/String;

.field private final mLocalDeviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

.field private mMinRangingIntervalMs:J

.field private mMinSlotDurationMs:I

.field private final mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

.field private final mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

.field private final mPeerDeviceTypes:Ljava/util/Map;

.field private final mPreambleIndexes:Ljava/util/Set;

.field private mSelectedConfig:Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method public static synthetic $r8$lambda$77nIYcJM_ba66WT6GLKsChmcibw(I)I
    .registers 1

    .line 203
    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCountryCode(Lcom/android/server/ranging/uwb/UwbConfigSelector;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMinSlotDurationMs(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mMinSlotDurationMs:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/uwb/UwbConfigSelector;)Lcom/android/x/ranging/com/google/common/collect/BiMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/uwb/UwbConfigSelector;)Landroid/ranging/SessionConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mselectChannel(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->selectChannel()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mselectConfigId(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->selectConfigId()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mselectPeerRole(Lcom/android/server/ranging/uwb/UwbConfigSelector;Ljava/util/Set;)Ljava/util/Map;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->selectPeerRole(Ljava/util/Set;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mselectPreambleIndex(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->selectPreambleIndex()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mselectRangingUpdateRate(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->selectRangingUpdateRate()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mselectSessionKeyInfo(Lcom/android/server/ranging/uwb/UwbConfigSelector;Landroid/ranging/RangingDevice;)[B
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->selectSessionKeyInfo(Landroid/ranging/RangingDevice;)[B

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x19

    const/16 v1, 0x20

    .line 90
    invoke-static {v0, v1}, Ljava/util/stream/IntStream;->rangeClosed(II)Ljava/util/stream/IntStream;

    move-result-object v0

    .line 91
    invoke-interface {v0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v0

    .line 92
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    sput-object v0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->HPRF_INDEXES:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/SessionHandle;Landroid/ranging/uwb/UwbRangingCapabilities;Lcom/android/server/ranging/oob/packets/DeviceType;)V
    .registers 6

    .line 163
    invoke-direct {p0}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;-><init>()V

    const/4 p3, 0x0

    .line 107
    iput-object p3, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

    .line 164
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 165
    iput-object p2, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 166
    iput-object p5, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mLocalDeviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    .line 167
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPeerDeviceTypes:Ljava/util/Map;

    .line 168
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->create()Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    .line 169
    new-instance p1, Ljava/util/HashSet;

    invoke-virtual {p4}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedConfigIds()Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mConfigIds:Ljava/util/Set;

    .line 170
    new-instance p1, Ljava/util/HashSet;

    invoke-virtual {p4}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedChannels()Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mChannels:Ljava/util/Set;

    .line 171
    new-instance p1, Ljava/util/HashSet;

    invoke-virtual {p4}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedPreambleIndexes()Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPreambleIndexes:Ljava/util/Set;

    .line 172
    invoke-virtual {p4}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedSlotDurations()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->min(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mMinSlotDurationMs:I

    .line 173
    invoke-virtual {p4}, Landroid/ranging/uwb/UwbRangingCapabilities;->getMinimumRangingInterval()Ljava/time/Duration;

    move-result-object p1

    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mMinRangingIntervalMs:J

    .line 174
    invoke-virtual {p4}, Landroid/ranging/uwb/UwbRangingCapabilities;->getCountryCode()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mCountryCode:Ljava/lang/String;

    return-void
.end method

.method private getFastestUpdateRateInRange(Landroid/util/Range;Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;)I
    .registers 5

    .line 411
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getRangingIntervalFast()I

    move-result p0

    int-to-long v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result p0

    if-eqz p0, :cond_11

    const/4 p0, 0x3

    return p0

    .line 413
    :cond_11
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getRangingIntervalNormal()I

    move-result p0

    int-to-long v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result p0

    if-eqz p0, :cond_22

    const/4 p0, 0x1

    return p0

    .line 415
    :cond_22
    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getRangingIntervalInfrequent()I

    move-result p0

    int-to-long v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result p0

    if-eqz p0, :cond_33

    const/4 p0, 0x2

    return p0

    .line 418
    :cond_33
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string p1, "Could not find update rate within the requested range that satisfies all peer capabilities"

    const/16 p2, 0x8

    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method

.method public static isCapableOfConfig(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/uwb/UwbRangingCapabilities;)Z
    .registers 7

    const/4 p0, 0x0

    if-nez p2, :cond_b

    .line 114
    sget-object p1, Lcom/android/server/ranging/uwb/UwbConfigSelector;->TAG:Ljava/lang/String;

    const-string p2, "Not capable of UWB"

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    .line 118
    :cond_b
    invoke-virtual {p1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getDeviceHandles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_18

    move v0, v1

    goto :goto_19

    :cond_18
    move v0, p0

    .line 120
    :goto_19
    invoke-virtual {p1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getSecurityLevel()I

    move-result v2

    if-nez v2, :cond_38

    if-eqz v0, :cond_38

    .line 122
    invoke-virtual {p2}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedConfigIds()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_38

    .line 124
    sget-object p1, Lcom/android/server/ranging/uwb/UwbConfigSelector;->TAG:Ljava/lang/String;

    const-string p2, "Does not support CONFIG_ID necessary for multicast with basic security"

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    .line 128
    :cond_38
    invoke-virtual {p1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getSecurityLevel()I

    move-result v2

    if-nez v2, :cond_56

    if-nez v0, :cond_56

    .line 130
    invoke-virtual {p2}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedConfigIds()Ljava/util/List;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_56

    .line 132
    sget-object p1, Lcom/android/server/ranging/uwb/UwbConfigSelector;->TAG:Ljava/lang/String;

    const-string p2, "Does not support CONFIG_ID necessary for unicast with basic security"

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    .line 136
    :cond_56
    invoke-virtual {p1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getSecurityLevel()I

    move-result v2

    if-ne v2, v1, :cond_75

    if-eqz v0, :cond_75

    .line 139
    invoke-virtual {p2}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedConfigIds()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_75

    .line 141
    sget-object p1, Lcom/android/server/ranging/uwb/UwbConfigSelector;->TAG:Ljava/lang/String;

    const-string p2, "Does not support CONFIG_ID necessary for multicast with secure security"

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    .line 145
    :cond_75
    invoke-virtual {p1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getSecurityLevel()I

    move-result p1

    if-ne p1, v1, :cond_94

    if-nez v0, :cond_94

    .line 148
    invoke-virtual {p2}, Landroid/ranging/uwb/UwbRangingCapabilities;->getSupportedConfigIds()Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_94

    .line 150
    sget-object p1, Lcom/android/server/ranging/uwb/UwbConfigSelector;->TAG:Ljava/lang/String;

    const-string p2, "Does not support CONFIG_ID necessary for unicast with secure security"

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    :cond_94
    return v1
.end method

.method private selectChannel()I
    .registers 4

    .line 316
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mChannels:Ljava/util/Set;

    const/16 v1, 0x9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    return v1

    .line 318
    :cond_f
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mChannels:Ljava/util/Set;

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    return v0

    .line 321
    :cond_1d
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string v0, "Not all peers support uwb channel 9 or 5"

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method

.method private selectConfigId()I
    .registers 4

    .line 288
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {v0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getSecurityLevel()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_16

    .line 289
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mConfigIds:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    return v1

    .line 292
    :cond_16
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {v0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getSecurityLevel()I

    move-result v0

    if-ne v0, v1, :cond_3a

    .line 293
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mConfigIds:Ljava/util/Set;

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    return v1

    .line 295
    :cond_2c
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mConfigIds:Ljava/util/Set;

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    return v0

    .line 300
    :cond_3a
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string v0, "Failed to find agreeable config id"

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method

.method private selectPeerRole(Ljava/util/Set;)Ljava/util/Map;
    .registers 8

    .line 387
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 388
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {v1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getDeviceHandles()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_13

    goto :goto_14

    :cond_13
    const/4 v2, 0x0

    .line 390
    :goto_14
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/ranging/RangingDevice;

    if-eqz v2, :cond_2c

    .line 392
    sget-object v3, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Responder:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Responder;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    .line 394
    :cond_2c
    invoke-static {}, Lcom/android/server/ranging/RangingInjector;->getInstance()Lcom/android/server/ranging/RangingInjector;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mLocalDeviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    .line 395
    invoke-virtual {v3, v4}, Lcom/android/server/ranging/RangingInjector;->getDeviceTypePowerRank(Lcom/android/server/ranging/oob/packets/DeviceType;)I

    move-result v3

    .line 396
    invoke-static {}, Lcom/android/server/ranging/RangingInjector;->getInstance()Lcom/android/server/ranging/RangingInjector;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPeerDeviceTypes:Ljava/util/Map;

    .line 397
    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/ranging/oob/packets/DeviceType;

    invoke-virtual {v4, v5}, Lcom/android/server/ranging/RangingInjector;->getDeviceTypePowerRank(Lcom/android/server/ranging/oob/packets/DeviceType;)I

    move-result v4

    if-le v3, v4, :cond_4b

    .line 401
    sget-object v3, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Responder:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Responder;

    goto :goto_4d

    :cond_4b
    sget-object v3, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Initiator:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;

    .line 398
    :goto_4d
    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    :cond_51
    return-object v0
.end method

.method private selectPreambleIndex()I
    .registers 3

    .line 329
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPreambleIndexes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_52

    .line 334
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPreambleIndexes:Ljava/util/Set;

    sget-object v1, Lcom/android/server/ranging/uwb/UwbConfigSelector;->HPRF_INDEXES:Ljava/util/Set;

    .line 335
    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/Sets;->intersection(Ljava/util/Set;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/Sets$SetView;

    move-result-object v0

    .line 338
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_32

    .line 339
    invoke-static {v0}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    .line 340
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 339
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 342
    :cond_32
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPreambleIndexes:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPreambleIndexes:Ljava/util/Set;

    .line 343
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    .line 342
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 330
    :cond_52
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string v0, "Peers do not share support for any uwb preamble indexes"

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method

.method private selectRangingUpdateRate()I
    .registers 7

    .line 350
    invoke-direct {p0}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->selectConfigId()I

    move-result v0

    .line 351
    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/Utils;->getRangingTimingParams(I)Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    move-result-object v1

    .line 355
    :try_start_8
    iget-wide v2, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mMinRangingIntervalMs:J

    .line 356
    invoke-virtual {v1}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getRangingIntervalFast()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 357
    invoke-virtual {v1}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getRangingIntervalInfrequent()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 355
    invoke-static {v2, v3}, Landroid/util/Range;->create(Ljava/lang/Comparable;Ljava/lang/Comparable;)Landroid/util/Range;

    move-result-object v0
    :try_end_24
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_24} :catch_64

    .line 372
    :try_start_24
    iget-object v2, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 373
    invoke-virtual {v2}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getFastestRangingInterval()Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 374
    invoke-virtual {v3}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getSlowestRangingInterval()Ljava/time/Duration;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/Duration;->toMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 372
    invoke-virtual {v0, v2, v3}, Landroid/util/Range;->intersect(Ljava/lang/Comparable;Ljava/lang/Comparable;)Landroid/util/Range;

    move-result-object v0
    :try_end_44
    .catch Ljava/lang/IllegalArgumentException; {:try_start_24 .. :try_end_44} :catch_45

    goto :goto_5f

    .line 376
    :catch_45
    iget-object v2, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {v2}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getFastestRangingInterval()Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-lez v2, :cond_5f

    const/4 p0, 0x2

    return p0

    .line 381
    :cond_5f
    :goto_5f
    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->getFastestUpdateRateInRange(Landroid/util/Range;Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;)I

    move-result p0

    return p0

    .line 359
    :catch_64
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Timings supported by selected config id "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " are incompatible with local or peer ranging interval capabilities"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method

.method private selectSessionKeyInfo(Landroid/ranging/RangingDevice;)[B
    .registers 5

    .line 306
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {p0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getSecurityLevel()I

    move-result p0

    if-nez p0, :cond_d

    const/16 p0, 0x8

    .line 307
    new-array p0, p0, [B

    goto :goto_11

    :cond_d
    const/16 p0, 0x10

    .line 309
    new-array p0, p0, [B

    .line 311
    :goto_11
    new-instance v0, Ljava/util/Random;

    invoke-virtual {p1}, Landroid/ranging/RangingDevice;->hashCode()I

    move-result p1

    int-to-long v1, p1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    invoke-virtual {v0, p0}, Ljava/util/Random;->nextBytes([B)V

    return-object p0
.end method


# virtual methods
.method public addPeerCapabilities(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/packets/Capabilities;Lcom/android/server/ranging/oob/packets/DeviceType;)V
    .registers 8

    .line 186
    instance-of v0, p2, Lcom/android/server/ranging/oob/packets/UwbCapabilities;

    if-eqz v0, :cond_80

    check-cast p2, Lcom/android/server/ranging/oob/packets/UwbCapabilities;

    .line 191
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->getRoles()B

    move-result v0

    sget-object v1, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Initiator:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;->toByte()B

    move-result v1

    and-int/2addr v0, v1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_76

    const/4 v0, 0x0

    .line 198
    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

    .line 200
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->getAddress()[B

    move-result-object v1

    invoke-static {v1}, Landroid/ranging/uwb/UwbAddress;->fromBytes([B)Landroid/ranging/uwb/UwbAddress;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/android/x/ranging/com/google/common/collect/BiMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mConfigIds:Ljava/util/Set;

    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->getConfigIds()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/ranging/common/RangingUtils;->bitset(I)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 202
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mChannels:Ljava/util/Set;

    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->getChannels()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/ranging/common/RangingUtils;->bitset(I)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 203
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPreambleIndexes:Ljava/util/Set;

    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->getPreambleIndexes()I

    move-result v1

    new-instance v2, Lcom/android/server/ranging/uwb/UwbConfigSelector$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/server/ranging/uwb/UwbConfigSelector$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, v2}, Lcom/android/server/ranging/common/RangingUtils;->bitset(ILjava/util/function/IntUnaryOperator;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 204
    iget v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mMinSlotDurationMs:I

    .line 205
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->getMinSlotDuration()B

    move-result v1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 204
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mMinSlotDurationMs:I

    .line 206
    iget-wide v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mMinRangingIntervalMs:J

    .line 207
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->getMinInterval()S

    move-result p2

    invoke-static {p2}, Ljava/lang/Short;->toUnsignedLong(S)J

    move-result-wide v2

    .line 206
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mMinRangingIntervalMs:J

    .line 208
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mPeerDeviceTypes:Ljava/util/Map;

    invoke-interface {p0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 192
    :cond_76
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string p1, "Peer does not support initiator role"

    const/16 p2, 0x8

    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw p0

    .line 187
    :cond_80
    const-string p0, " expected UWB capabilities but got "

    invoke-static {p1, p0, p2}, Lcom/android/server/ranging/cs/CsConfigSelector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public selectLocalConfigs(Ljava/util/Set;)Ljava/util/Set;
    .registers 3

    .line 215
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

    if-nez v0, :cond_b

    new-instance v0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

    invoke-direct {v0, p0, p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;-><init>(Lcom/android/server/ranging/uwb/UwbConfigSelector;Ljava/util/Set;)V

    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

    .line 216
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public selectRemoteConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 4

    .line 223
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

    if-nez v0, :cond_f

    new-instance v0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;-><init>(Lcom/android/server/ranging/uwb/UwbConfigSelector;Ljava/util/Set;)V

    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

    .line 224
    :cond_f
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->getPeerConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;

    move-result-object p0

    return-object p0
.end method
