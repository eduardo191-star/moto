.class public Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;
.super Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;
.source "WifiPdConfigSelector.java"


# static fields
.field private static final CHANNEL_PRIORITY_MHZ:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

.field private static final TAG:Ljava/lang/String; = "WifiPdConfigSelector"

.field private static final UPDATE_RATES:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;


# instance fields
.field private final mLocalMacAddress:Landroid/net/MacAddress;

.field private mMaxCompatibleChannelWidth:I

.field private mMaxCompatiblePreamble:I

.field private mMinRangingInterval11az:Ljava/time/Duration;

.field private mMinRangingInterval11mc:Ljava/time/Duration;

.field private final mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

.field private mSelectedConfig:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;

.field private final mSupportedChannels:Ljava/util/Set;

.field private final mSupportedPasnModes:Ljava/util/Set;

.field private mSupports80211az:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmLocalMacAddress(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Landroid/net/MacAddress;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mLocalMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxCompatibleChannelWidth(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMaxCompatibleChannelWidth:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxCompatiblePreamble(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMaxCompatiblePreamble:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMinRangingInterval11az(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Ljava/time/Duration;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMinRangingInterval11az:Ljava/time/Duration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMinRangingInterval11mc(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Ljava/time/Duration;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMinRangingInterval11mc:Ljava/time/Duration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOobConfig(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Landroid/ranging/oob/OobInitiatorRangingConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Landroid/ranging/SessionConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedChannels(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupportedChannels:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedPasnModes(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupportedPasnModes:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupports80211az(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupports80211az:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetCHANNEL_PRIORITY_MHZ()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->CHANNEL_PRIORITY_MHZ:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetUPDATE_RATES()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->UPDATE_RATES:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgenerateRandomPskBytes()Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->generateRandomPskBytes()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 10

    const/16 v0, 0x143c

    .line 79
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v0, 0x1450

    .line 80
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v0, 0x1464

    .line 81
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v0, 0x1478

    .line 82
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v0, 0x1685

    .line 83
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v0, 0x1699

    .line 84
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v0, 0x16ad

    .line 85
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v7, 0x16c1

    .line 86
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v8, 0x96c

    .line 87
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v9, 0x99e

    .line 88
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v0, v7, v8, v9}, [Ljava/lang/Integer;

    move-result-object v7

    .line 78
    invoke-static/range {v1 .. v7}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->CHANNEL_PRIORITY_MHZ:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    const/4 v0, 0x3

    .line 92
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    .line 93
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    .line 94
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 91
    invoke-static {v0, v1, v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->UPDATE_RATES:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    return-void
.end method

.method public constructor <init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;)V
    .registers 7

    .line 117
    invoke-direct {p0}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;-><init>()V

    const-wide/16 v0, 0xc8

    .line 106
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMinRangingInterval11mc:Ljava/time/Duration;

    .line 107
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMinRangingInterval11az:Ljava/time/Duration;

    const/4 v0, 0x0

    .line 112
    iput-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    .line 118
    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 119
    iput-object p2, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 120
    new-instance p1, Ljava/util/HashSet;

    invoke-virtual {p3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getSupportedPasnModes()Ljava/util/Set;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupportedPasnModes:Ljava/util/Set;

    .line 121
    new-instance p1, Ljava/util/HashSet;

    .line 122
    invoke-virtual {p3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getSupportedDiscoveryChannelFrequenciesMhz()Ljava/util/Set;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupportedChannels:Ljava/util/Set;

    .line 123
    invoke-virtual {p3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getMaxPreamble()I

    move-result p1

    iput p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMaxCompatiblePreamble:I

    .line 124
    invoke-virtual {p3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getMaxChannelWidth()I

    move-result p1

    iput p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMaxCompatibleChannelWidth:I

    .line 125
    invoke-virtual {p3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->is80211azNtbSupported()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupports80211az:Z

    .line 126
    invoke-virtual {p3}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->getProximityDetectionMacAddress()Landroid/net/MacAddress;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mLocalMacAddress:Landroid/net/MacAddress;

    return-void
.end method

.method public static convertChannelToFrequency(I)I
    .registers 5

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ge p0, v1, :cond_5

    return v0

    :cond_5
    if-lt p0, v1, :cond_10

    const/16 v2, 0xd

    if-gt p0, v2, :cond_10

    mul-int/lit8 p0, p0, 0x5

    add-int/lit16 p0, p0, 0x967

    return p0

    :cond_10
    const/16 v2, 0xe

    if-ne p0, v2, :cond_17

    const/16 p0, 0x9b4

    return p0

    :cond_17
    const/16 v2, 0x24

    if-lt p0, v2, :cond_30

    const/16 v2, 0xa5

    if-gt p0, v2, :cond_30

    .line 422
    rem-int/lit8 v2, p0, 0x4

    if-eqz v2, :cond_2b

    const/4 v3, 0x4

    if-eq v2, v3, :cond_2b

    if-eq v2, v1, :cond_2b

    const/4 v1, 0x3

    if-ne v2, v1, :cond_30

    :cond_2b
    mul-int/lit8 p0, p0, 0x5

    add-int/lit16 p0, p0, 0x1388

    return p0

    :cond_30
    return v0
.end method

.method public static convertFrequencyToChannel(I)I
    .registers 3

    const/16 v0, 0x96c

    const/4 v1, -0x1

    if-lt p0, v0, :cond_1a

    const/16 v0, 0x9a8

    if-gt p0, v0, :cond_1a

    const/16 v0, 0x9b4

    if-ne p0, v0, :cond_10

    const/16 p0, 0xe

    return p0

    :cond_10
    add-int/lit16 p0, p0, -0x967

    .line 381
    div-int/lit8 v0, p0, 0x5

    .line 383
    rem-int/lit8 p0, p0, 0x5

    if-nez p0, :cond_19

    return v0

    :cond_19
    return v1

    :cond_1a
    const/16 v0, 0x143c

    if-lt p0, v0, :cond_2b

    const/16 v0, 0x16c1

    if-gt p0, v0, :cond_2b

    add-int/lit16 p0, p0, -0x1388

    .line 392
    div-int/lit8 v0, p0, 0x5

    .line 394
    rem-int/lit8 p0, p0, 0x5

    if-nez p0, :cond_2b

    return v0

    :cond_2b
    return v1
.end method

.method private static generateRandomPskBytes()Ljava/lang/String;
    .registers 6

    .line 436
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    .line 437
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x14

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v2, :cond_21

    const/16 v4, 0x3e

    .line 439
    invoke-virtual {v0, v4}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v4

    const-string v5, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .line 441
    :cond_21
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getDiscoveryChannelMhz(Lcom/android/server/ranging/oob/packets/DiscoveryChannels;)Ljava/util/Set;
    .registers 3

    .line 323
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 327
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->getChannel1()Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x96c

    .line 328
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 331
    :cond_14
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->getChannel11()Z

    move-result v1

    if-eqz v1, :cond_23

    const/16 v1, 0x99e

    .line 332
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 338
    :cond_23
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->getChannel36()Z

    move-result v1

    if-eqz v1, :cond_32

    const/16 v1, 0x143c

    .line 339
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 342
    :cond_32
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->getChannel40()Z

    move-result v1

    if-eqz v1, :cond_41

    const/16 v1, 0x1450

    .line 343
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 346
    :cond_41
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->getChannel44()Z

    move-result v1

    if-eqz v1, :cond_50

    const/16 v1, 0x1464

    .line 347
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 350
    :cond_50
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->getChannel48()Z

    move-result v1

    if-eqz v1, :cond_5f

    const/16 v1, 0x1478

    .line 351
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 356
    :cond_5f
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->getChannel153()Z

    move-result v1

    if-eqz v1, :cond_6e

    const/16 v1, 0x1685

    .line 357
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 360
    :cond_6e
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->getChannel157()Z

    move-result v1

    if-eqz v1, :cond_7d

    const/16 v1, 0x1699

    .line 361
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 364
    :cond_7d
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->getChannel161()Z

    move-result v1

    if-eqz v1, :cond_8c

    const/16 v1, 0x16ad

    .line 365
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 368
    :cond_8c
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->getChannel165()Z

    move-result p0

    if-eqz p0, :cond_9b

    const/16 p0, 0x16c1

    .line 369
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_9b
    return-object v0
.end method

.method public static isCapableOfConfig(Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_b

    .line 134
    sget-object p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Not capable of Wifi PD"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 138
    :cond_b
    invoke-virtual {p0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/time/Duration;

    invoke-virtual {v1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v1

    .line 139
    invoke-virtual {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->get80211azNtbMinRangingInterval()Ljava/time/Duration;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/Duration;->toMillis()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-gez v1, :cond_47

    .line 140
    invoke-virtual {p0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object p0

    invoke-virtual {p0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/time/Duration;

    invoke-virtual {p0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v1

    .line 141
    invoke-virtual {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->get80211mcMinRangingInterval()Ljava/time/Duration;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/Duration;->toMillis()J

    move-result-wide p0

    cmp-long p0, v1, p0

    if-gez p0, :cond_47

    .line 142
    sget-object p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Local config does not support configured ranging intervals"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_47
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public addPeerCapabilities(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/packets/Capabilities;Lcom/android/server/ranging/oob/packets/DeviceType;)V
    .registers 8

    .line 153
    instance-of p1, p2, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;

    const/4 p3, 0x0

    if-eqz p1, :cond_a5

    check-cast p2, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;

    const/4 p1, 0x0

    .line 157
    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    .line 158
    iget-boolean p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupports80211az:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_17

    .line 159
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->getFeature11az()Z

    move-result p1

    if-eqz p1, :cond_17

    move p1, v0

    goto :goto_18

    :cond_17
    move p1, p3

    :goto_18
    iput-boolean p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupports80211az:Z

    .line 160
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 161
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->getAuthenticatedPasnSupport()Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 162
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 164
    :cond_2c
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->getUnauthenticatedPasnSupport()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 165
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 167
    :cond_39
    iget-object p3, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupportedPasnModes:Ljava/util/Set;

    invoke-interface {p3, p1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 168
    iget-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupportedChannels:Ljava/util/Set;

    new-instance p3, Ljava/util/HashSet;

    .line 170
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->getChannels()Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    move-result-object v0

    .line 169
    invoke-static {v0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->getDiscoveryChannelMhz(Lcom/android/server/ranging/oob/packets/DiscoveryChannels;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {p3, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 168
    invoke-interface {p1, p3}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 171
    iget p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMaxCompatiblePreamble:I

    .line 172
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->getMaxPreamble()Lcom/android/server/ranging/oob/packets/PreambleType;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/server/ranging/oob/packets/PreambleType;->toByte()B

    move-result p3

    .line 171
    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMaxCompatiblePreamble:I

    .line 173
    iget p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMaxCompatibleChannelWidth:I

    .line 174
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->getMinInterval11mc()S

    move-result p3

    .line 173
    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMaxCompatibleChannelWidth:I

    .line 176
    iget-boolean p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSupports80211az:Z

    if-eqz p1, :cond_8a

    iget-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMinRangingInterval11az:Ljava/time/Duration;

    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    .line 177
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->getMinInterval11az()S

    move-result p1

    int-to-long v2, p1

    cmp-long p1, v0, v2

    if-gez p1, :cond_8a

    .line 179
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->getMinInterval11az()S

    move-result p1

    int-to-long v0, p1

    .line 178
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMinRangingInterval11az:Ljava/time/Duration;

    .line 182
    :cond_8a
    iget-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMinRangingInterval11mc:Ljava/time/Duration;

    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    .line 183
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->getMinInterval11mc()S

    move-result p1

    int-to-long v2, p1

    cmp-long p1, v0, v2

    if-gez p1, :cond_a4

    .line 185
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->getMinInterval11mc()S

    move-result p1

    int-to-long p1, p1

    .line 184
    invoke-static {p1, p2}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mMinRangingInterval11mc:Ljava/time/Duration;

    :cond_a4
    return-void

    .line 154
    :cond_a5
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected capabilities: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p3}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method

.method public selectLocalConfigs(Ljava/util/Set;)Ljava/util/Set;
    .registers 3

    .line 194
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    if-nez v0, :cond_b

    .line 195
    new-instance v0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;-><init>(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)V

    iput-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    .line 197
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    invoke-static {p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->-$$Nest$mgetLocalConfigs(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public selectRemoteConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 2

    .line 204
    iget-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    if-nez p1, :cond_b

    .line 205
    new-instance p1, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;-><init>(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)V

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    .line 207
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;

    invoke-static {p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->-$$Nest$mgetPeerConfig(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;)Lcom/android/server/ranging/oob/packets/Configuration;

    move-result-object p0

    return-object p0
.end method
