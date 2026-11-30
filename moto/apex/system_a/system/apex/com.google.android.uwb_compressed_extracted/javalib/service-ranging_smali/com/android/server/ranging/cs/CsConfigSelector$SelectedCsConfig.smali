.class Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;
.super Ljava/lang/Object;
.source "CsConfigSelector.java"


# instance fields
.field private final mRangingUpdateRate:I

.field private final mSecurityLevel:I

.field final synthetic this$0:Lcom/android/server/ranging/cs/CsConfigSelector;


# direct methods
.method public static synthetic $r8$lambda$GgOwyEKCwaecASHM-W0L2V14hhk(Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/cs/CsConfig;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->lambda$getLocalConfigs$1(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/cs/CsConfig;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uXKtM3SZ83IMk5W6VBVuFMH8fhY(Landroid/ranging/RangingDevice;Landroid/ranging/oob/DeviceHandle;)Z
    .registers 2

    .line 154
    invoke-virtual {p1}, Landroid/ranging/oob/DeviceHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/ranging/RangingDevice;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/server/ranging/cs/CsConfigSelector;)V
    .registers 3

    .line 140
    iput-object p1, p0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->this$0:Lcom/android/server/ranging/cs/CsConfigSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    invoke-static {p1}, Lcom/android/server/ranging/cs/CsConfigSelector;->-$$Nest$mselectRangingUpdateRate(Lcom/android/server/ranging/cs/CsConfigSelector;)I

    move-result v0

    iput v0, p0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->mRangingUpdateRate:I

    .line 142
    invoke-static {p1}, Lcom/android/server/ranging/cs/CsConfigSelector;->-$$Nest$mselectSecurityLevel(Lcom/android/server/ranging/cs/CsConfigSelector;)I

    move-result p1

    iput p1, p0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->mSecurityLevel:I

    return-void
.end method

.method private synthetic lambda$getLocalConfigs$1(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/cs/CsConfig;
    .registers 6

    .line 151
    const-string v0, "rangingStackUpdates26Q2"

    invoke-static {v0}, Lcom/android/server/ranging/RangingInjector;->isFlagEnabled(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_34

    .line 152
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->this$0:Lcom/android/server/ranging/cs/CsConfigSelector;

    invoke-static {v0}, Lcom/android/server/ranging/cs/CsConfigSelector;->-$$Nest$fgetmOobConfig(Lcom/android/server/ranging/cs/CsConfigSelector;)Landroid/ranging/oob/OobInitiatorRangingConfig;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getDeviceHandles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1}, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig$$ExternalSyntheticLambda1;-><init>(Landroid/ranging/RangingDevice;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 155
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    new-instance v2, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .line 159
    :cond_34
    new-instance v0, Lcom/android/server/ranging/cs/CsConfig;

    new-instance v2, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;

    iget-object v3, p0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->this$0:Lcom/android/server/ranging/cs/CsConfigSelector;

    invoke-static {v3}, Lcom/android/server/ranging/cs/CsConfigSelector;->-$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/cs/CsConfigSelector;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v3

    .line 161
    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v2, v3}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->mRangingUpdateRate:I

    .line 162
    invoke-virtual {v2, v3}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->setRangingUpdateRate(I)Landroid/ranging/ble/cs/BleCsRangingParams$Builder;

    move-result-object v2

    iget v3, p0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->mSecurityLevel:I

    .line 163
    invoke-virtual {v2, v3}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->setSecurityLevel(I)Landroid/ranging/ble/cs/BleCsRangingParams$Builder;

    move-result-object v2

    const/4 v3, 0x0

    .line 164
    invoke-virtual {v2, v3}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->setLocationType(I)Landroid/ranging/ble/cs/BleCsRangingParams$Builder;

    move-result-object v2

    const/4 v3, 0x2

    .line 165
    invoke-virtual {v2, v3}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->setSightType(I)Landroid/ranging/ble/cs/BleCsRangingParams$Builder;

    move-result-object v2

    .line 167
    invoke-virtual {v2}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->build()Landroid/ranging/ble/cs/BleCsRangingParams;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->this$0:Lcom/android/server/ranging/cs/CsConfigSelector;

    invoke-static {p0}, Lcom/android/server/ranging/cs/CsConfigSelector;->-$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/cs/CsConfigSelector;)Landroid/ranging/SessionConfig;

    move-result-object p0

    invoke-direct {v0, v2, p0, p1, v1}, Lcom/android/server/ranging/cs/CsConfig;-><init>(Landroid/ranging/ble/cs/BleCsRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;Landroid/bluetooth/BluetoothDevice;)V

    return-object v0
.end method


# virtual methods
.method public getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 4

    .line 146
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->this$0:Lcom/android/server/ranging/cs/CsConfigSelector;

    invoke-static {v0}, Lcom/android/server/ranging/cs/CsConfigSelector;->-$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/cs/CsConfigSelector;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v0

    .line 147
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda0;-><init>(Lcom/android/x/ranging/com/google/common/collect/BiMap;)V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;)V

    .line 148
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 172
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->toImmutableSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    return-object p0
.end method

.method public getPeerConfig()Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 2

    .line 176
    new-instance v0, Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;-><init>()V

    iget p0, p0, Lcom/android/server/ranging/cs/CsConfigSelector$SelectedCsConfig;->mSecurityLevel:I

    int-to-byte p0, p0

    .line 177
    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;->setSecurityLevel(B)Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;

    move-result-object p0

    const-string v0, "00:00:00:00:00:00"

    .line 178
    invoke-static {v0}, Lcom/android/server/ranging/common/RangingUtils;->macAddressToBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;

    move-result-object p0

    .line 179
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/BleCsConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/BleCsConfiguration;

    move-result-object p0

    return-object p0
.end method
