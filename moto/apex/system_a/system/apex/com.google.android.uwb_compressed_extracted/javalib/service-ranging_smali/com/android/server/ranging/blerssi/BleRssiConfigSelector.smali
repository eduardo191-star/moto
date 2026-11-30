.class public Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;
.super Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;
.source "BleRssiConfigSelector.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BleRssiConfigSelector"


# instance fields
.field private final mLocalAddress:Ljava/lang/String;

.field private final mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

.field private final mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

.field private mSelectedConfig:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method public static synthetic $r8$lambda$shEocg3s30kEsWN5BAC4ue0wlV8()Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;
    .registers 3

    .line 173
    new-instance v0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string v1, "Configured ranging interval range is incompatible with BLE RSSI"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetmLocalAddress(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mLocalAddress:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOobConfig(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)Landroid/ranging/oob/OobInitiatorRangingConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)Lcom/android/x/ranging/com/google/common/collect/BiMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)Landroid/ranging/SessionConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mselectRangingUpdateRate(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->selectRangingUpdateRate()I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;)V
    .registers 5

    .line 88
    invoke-direct {p0}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelector;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    .line 89
    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 90
    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 91
    invoke-virtual {p3}, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;->getBluetoothAddress()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mLocalAddress:Ljava/lang/String;

    .line 92
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->create()Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    return-void
.end method

.method public static isCapableOfConfig(Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p1, :cond_b

    .line 70
    sget-object p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Not capable of BLE RSSI"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 75
    :cond_b
    invoke-virtual {p0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object p0

    sget-object p1, Lcom/android/server/ranging/blerssi/BleRssiConfig;->BLE_RSSI_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    .line 74
    invoke-static {p0, p1}, Lcom/android/server/ranging/common/ConfigurationUtils;->getUpdateRateFromDurationRange(Landroid/util/Range;Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)Ljava/util/Optional;

    move-result-object p0

    .line 75
    invoke-virtual {p0}, Ljava/util/Optional;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_23

    .line 77
    sget-object p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->TAG:Ljava/lang/String;

    const-string p1, "Not capable of configured ranging interval"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_23
    const/4 p0, 0x1

    return p0
.end method

.method private selectRangingUpdateRate()I
    .registers 2

    .line 171
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mOobConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 172
    invoke-virtual {p0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object p0

    sget-object v0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->BLE_RSSI_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    .line 171
    invoke-static {p0, v0}, Lcom/android/server/ranging/common/ConfigurationUtils;->getUpdateRateFromDurationRange(Landroid/util/Range;Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$$ExternalSyntheticLambda0;-><init>()V

    .line 173
    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method


# virtual methods
.method public addPeerCapabilities(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/packets/Capabilities;Lcom/android/server/ranging/oob/packets/DeviceType;)V
    .registers 4

    .line 100
    instance-of p3, p2, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities;

    if-eqz p3, :cond_14

    check-cast p2, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities;

    .line 107
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/BiMap;

    invoke-virtual {p2}, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities;->getAddress()[B

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/ranging/common/RangingUtils;->macAddressToString([B)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/BiMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 101
    :cond_14
    const-string p0, " expected BLE RSSI capabilities but got "

    invoke-static {p1, p0, p2}, Lcom/android/server/ranging/cs/CsConfigSelector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public selectLocalConfigs(Ljava/util/Set;)Ljava/util/Set;
    .registers 3

    .line 114
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    if-nez v0, :cond_b

    new-instance v0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;-><init>(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)V

    iput-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    .line 115
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public selectRemoteConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 2

    .line 122
    iget-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    if-nez p1, :cond_b

    new-instance p1, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;-><init>(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)V

    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    .line 123
    :cond_b
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->mSelectedConfig:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;

    invoke-virtual {p0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->getPeerConfig()Lcom/android/server/ranging/oob/packets/Configuration;

    move-result-object p0

    return-object p0
.end method
