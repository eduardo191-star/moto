.class public Lcom/android/server/ranging/cs/CsConfigSelector;
.super Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;
.source "CsConfigSelector.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CsConfigSelector"


# instance fields
.field private final mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

.field private final mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

.field private final mSecurityLevels:Ljava/util/Set;

.field private mSelectedConfig:Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method public static synthetic $r8$lambda$E_OGBLyWtSFASMTKsaGEjg2mtY8()Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;
    .registers 3

    .line 196
    new-instance v0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string v1, "Configured ranging interval range is incompatible with BLE CS"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetmOobConfig(Lcom/android/server/ranging/cs/CsConfigSelector;)Landroid/ranging/oob/OobInitiatorRangingConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/cs/CsConfigSelector;)Lcom/android/x/ranging/com/google/common/collect/BiMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/cs/CsConfigSelector;)Landroid/ranging/SessionConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mselectRangingUpdateRate(Lcom/android/server/ranging/cs/CsConfigSelector;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/cs/CsConfigSelector;->selectRangingUpdateRate()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mselectSecurityLevel(Lcom/android/server/ranging/cs/CsConfigSelector;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/cs/CsConfigSelector;->selectSecurityLevel()I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/ble/cs/BleCsRangingCapabilities;)V
    .registers 5

    .line 99
    invoke-direct {p0}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;

    .line 100
    iput-object p1, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 101
    iput-object p2, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 102
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->create()Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    .line 103
    invoke-virtual {p3}, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->getSupportedSecurityLevels()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSecurityLevels:Ljava/util/Set;

    return-void
.end method

.method public static isCapableOfConfig(Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/ble/cs/BleCsRangingCapabilities;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_b

    .line 74
    sget-object p0, Lcom/android/server/ranging/cs/CsConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Not capable of BLE CS"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 78
    :cond_b
    invoke-virtual {p1}, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->getSupportedSecurityLevels()Ljava/util/Set;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_31

    .line 79
    invoke-virtual {p1}, Landroid/ranging/ble/cs/BleCsRangingCapabilities;->getSupportedSecurityLevels()Ljava/util/Set;

    move-result-object p1

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_31

    .line 81
    sget-object p0, Lcom/android/server/ranging/cs/CsConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Not capable of configurable security levels"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 86
    :cond_31
    invoke-virtual {p0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object p0

    sget-object p1, Lcom/android/server/ranging/cs/CsConfig;->CS_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    .line 85
    invoke-static {p0, p1}, Lcom/android/server/ranging/common/ConfigurationUtils;->getUpdateRateFromDurationRange(Landroid/util/Range;Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)Ljava/util/Optional;

    move-result-object p0

    .line 86
    invoke-virtual {p0}, Ljava/util/Optional;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_49

    .line 88
    sget-object p0, Lcom/android/server/ranging/cs/CsConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Not capable of configured ranging interval"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_49
    return v2
.end method

.method private selectRangingUpdateRate()I
    .registers 2

    .line 194
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 195
    invoke-virtual {p0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object p0

    sget-object v0, Lcom/android/server/ranging/cs/CsConfig;->CS_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    .line 194
    invoke-static {p0, v0}, Lcom/android/server/ranging/common/ConfigurationUtils;->getUpdateRateFromDurationRange(Landroid/util/Range;Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lcom/android/server/ranging/cs/CsConfigSelector$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/ranging/cs/CsConfigSelector$$ExternalSyntheticLambda1;-><init>()V

    .line 196
    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private selectSecurityLevel()I
    .registers 4

    .line 184
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {v0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getSecurityLevel()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_17

    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSecurityLevels:Ljava/util/Set;

    const/4 v0, 0x4

    .line 185
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    return v0

    :cond_17
    return v1
.end method


# virtual methods
.method public addPeerCapabilities(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/packets/Capabilities;Lcom/android/server/ranging/oob/packets/DeviceType;)V
    .registers 4

    .line 111
    instance-of p3, p2, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;

    if-eqz p3, :cond_14

    check-cast p2, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;

    .line 117
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->getAddress()[B

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/ranging/common/RangingUtils;->macAddressToString([B)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/BiMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 112
    :cond_14
    const-string p0, " expected CS capabilities but got "

    invoke-static {p1, p0, p2}, Lcom/android/server/ranging/cs/CsConfigSelector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public selectLocalConfigs(Ljava/util/Set;)Ljava/util/Set;
    .registers 3

    .line 124
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;

    if-nez v0, :cond_b

    new-instance v0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;-><init>(Lcom/android/server/ranging/cs/CsConfigSelector;)V

    iput-object v0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;

    .line 125
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public selectRemoteConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 2

    .line 132
    iget-object p1, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;

    if-nez p1, :cond_b

    new-instance p1, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;-><init>(Lcom/android/server/ranging/cs/CsConfigSelector;)V

    iput-object p1, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;

    .line 133
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;

    invoke-virtual {p0}, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->getPeerConfig()Lcom/android/server/ranging/oob/packets/Configuration;

    move-result-object p0

    return-object p0
.end method
