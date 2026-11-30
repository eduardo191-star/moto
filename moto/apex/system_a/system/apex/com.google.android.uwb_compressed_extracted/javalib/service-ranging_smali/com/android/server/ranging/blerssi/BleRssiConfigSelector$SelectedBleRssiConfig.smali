.class Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;
.super Ljava/lang/Object;
.source "BleRssiConfigSelector.java"


# instance fields
.field private final mRangingUpdateRate:I

.field final synthetic this$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;


# direct methods
.method public static synthetic $r8$lambda$YctayB-xJRujOqy2-bx8x0KZA-c(Landroid/ranging/RangingDevice;Landroid/ranging/oob/DeviceHandle;)Z
    .registers 2

    .line 143
    invoke-virtual {p1}, Landroid/ranging/oob/DeviceHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/ranging/RangingDevice;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$_Gjk9UXRJsO5onvVYI87_5NIcpA(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/blerssi/BleRssiConfig;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->lambda$getLocalConfigs$1(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/blerssi/BleRssiConfig;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)V
    .registers 2

    .line 129
    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->this$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    invoke-static {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->-$$Nest$mselectRangingUpdateRate(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)I

    move-result p1

    iput p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->mRangingUpdateRate:I

    return-void
.end method

.method private synthetic lambda$getLocalConfigs$1(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/blerssi/BleRssiConfig;
    .registers 10

    .line 137
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->this$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;

    invoke-static {v0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->-$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 140
    const-string v0, "rangingStackUpdates26Q2"

    invoke-static {v0}, Lcom/android/server/ranging/RangingInjector;->isFlagEnabled(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_40

    .line 141
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->this$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;

    invoke-static {v0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->-$$Nest$fgetmOobConfig(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)Landroid/ranging/oob/OobInitiatorRangingConfig;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getDeviceHandles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda2;-><init>(Landroid/ranging/RangingDevice;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 144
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

    :cond_40
    move-object v7, v1

    .line 148
    new-instance v2, Lcom/android/server/ranging/blerssi/BleRssiConfig;

    new-instance v0, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->this$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;

    invoke-static {v1}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->-$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v1

    .line 151
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->mRangingUpdateRate:I

    .line 152
    invoke-virtual {v0, v1}, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;->setRangingUpdateRate(I)Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;

    move-result-object v0

    .line 153
    invoke-virtual {v0}, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;->build()Landroid/ranging/ble/rssi/BleRssiRangingParams;

    move-result-object v4

    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->this$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;

    invoke-static {p0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->-$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)Landroid/ranging/SessionConfig;

    move-result-object v5

    const/4 v3, 0x1

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Lcom/android/server/ranging/blerssi/BleRssiConfig;-><init>(ILandroid/ranging/ble/rssi/BleRssiRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;Landroid/bluetooth/BluetoothDevice;)V

    return-object v2
.end method


# virtual methods
.method public getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 4

    .line 134
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->this$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;

    invoke-static {v0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->-$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v0

    .line 135
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda0;-><init>(Lcom/android/x/ranging/com/google/common/collect/BiMap;)V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;)V

    .line 136
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 158
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->toImmutableSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    return-object p0
.end method

.method public getPeerConfig()Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 2

    .line 162
    new-instance v0, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;-><init>()V

    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig;->this$0:Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;

    invoke-static {p0}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->-$$Nest$fgetmLocalAddress(Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;)Ljava/lang/String;

    move-result-object p0

    .line 163
    invoke-static {p0}, Lcom/android/server/ranging/common/RangingUtils;->macAddressToBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;

    move-result-object p0

    .line 164
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;

    move-result-object p0

    return-object p0
.end method
