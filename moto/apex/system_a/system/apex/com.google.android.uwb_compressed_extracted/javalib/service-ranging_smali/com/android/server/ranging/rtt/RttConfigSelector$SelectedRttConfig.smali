.class Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;
.super Ljava/lang/Object;
.source "RttConfigSelector.java"


# instance fields
.field private final mRangingUpdateRate:I

.field final synthetic this$0:Lcom/android/server/ranging/rtt/RttConfigSelector;


# direct methods
.method public static synthetic $r8$lambda$OyxD_v3ZoRDatsqwhCB5z-I3wDs(Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/rtt/RttConfig;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;->lambda$getLocalConfigs$1(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/rtt/RttConfig;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UaG5NBFoq3N2g05RZth73jEKXPo()Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;
    .registers 3

    .line 156
    new-instance v0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string v1, "Configured ranging interval range is incompatible with Wifi RTT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method constructor <init>(Lcom/android/server/ranging/rtt/RttConfigSelector;)V
    .registers 3

    .line 153
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;->this$0:Lcom/android/server/ranging/rtt/RttConfigSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttConfigSelector;->-$$Nest$fgetmOobConfig(Lcom/android/server/ranging/rtt/RttConfigSelector;)Landroid/ranging/oob/OobInitiatorRangingConfig;

    move-result-object p1

    .line 155
    invoke-virtual {p1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object p1

    sget-object v0, Lcom/android/server/ranging/rtt/RttConfigSelector;->RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    .line 154
    invoke-static {p1, v0}, Lcom/android/server/ranging/common/ConfigurationUtils;->getUpdateRateFromDurationRange(Landroid/util/Range;Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig$$ExternalSyntheticLambda1;-><init>()V

    .line 156
    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;->mRangingUpdateRate:I

    return-void
.end method

.method private synthetic lambda$getLocalConfigs$1(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/rtt/RttConfig;
    .registers 6

    .line 164
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;->this$0:Lcom/android/server/ranging/rtt/RttConfigSelector;

    invoke-static {v0}, Lcom/android/server/ranging/rtt/RttConfigSelector;->-$$Nest$fgetmRangingDevices(Lcom/android/server/ranging/rtt/RttConfigSelector;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;

    .line 165
    new-instance v1, Lcom/android/server/ranging/rtt/RttConfig;

    new-instance v2, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;

    iget-object v3, v0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;->mServiceName:Ljava/lang/String;

    invoke-direct {v2, v3}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, v0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;->mUsePeriodicRangingFeature:Z

    .line 168
    invoke-virtual {v2, v0}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->setPeriodicRangingHwFeatureEnabled(Z)Landroid/ranging/wifi/rtt/RttRangingParams$Builder;

    move-result-object v0

    .line 170
    invoke-virtual {v0}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->build()Landroid/ranging/wifi/rtt/RttRangingParams;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;->this$0:Lcom/android/server/ranging/rtt/RttConfigSelector;

    invoke-static {p0}, Lcom/android/server/ranging/rtt/RttConfigSelector;->-$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/rtt/RttConfigSelector;)Landroid/ranging/SessionConfig;

    move-result-object p0

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0, p0, p1}, Lcom/android/server/ranging/rtt/RttConfig;-><init>(ILandroid/ranging/wifi/rtt/RttRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V

    return-object v1
.end method


# virtual methods
.method public getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 3

    .line 163
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 173
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->toImmutableSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    return-object p0
.end method

.method public getPeerConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 4

    .line 178
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;->this$0:Lcom/android/server/ranging/rtt/RttConfigSelector;

    invoke-static {p0}, Lcom/android/server/ranging/rtt/RttConfigSelector;->-$$Nest$fgetmRangingDevices(Lcom/android/server/ranging/rtt/RttConfigSelector;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;

    .line 179
    iget p1, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;->mOobVersion:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_33

    .line 180
    new-instance p1, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    invoke-direct {p1}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;-><init>()V

    sget-object v0, Lcom/android/server/ranging/oob/packets/WifiDeviceRole;->Responder:Lcom/android/server/ranging/oob/packets/WifiDeviceRole$Responder;

    .line 181
    invoke-virtual {p1, v0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->setDeviceRole(Lcom/android/server/ranging/oob/packets/WifiDeviceRole;)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;->mServiceName:Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 183
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 182
    invoke-virtual {p1, v0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->setServiceName([B)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    move-result-object p1

    iget-boolean p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;->mUsePeriodicRangingFeature:Z

    .line 184
    invoke-virtual {p1, p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->setPeriodic(Z)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    move-result-object p0

    .line 185
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;

    move-result-object p0

    return-object p0

    .line 188
    :cond_33
    new-instance p1, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;

    invoke-direct {p1}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;-><init>()V

    sget-object v0, Lcom/android/server/ranging/oob/packets/WifiDeviceRole;->Responder:Lcom/android/server/ranging/oob/packets/WifiDeviceRole$Responder;

    .line 189
    invoke-virtual {p1, v0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->setDeviceRole(Lcom/android/server/ranging/oob/packets/WifiDeviceRole;)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;->mServiceName:Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 191
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 190
    invoke-virtual {p1, v0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->setServiceName([B)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;

    move-result-object p1

    iget-boolean p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$RttDeviceConfig;->mUsePeriodicRangingFeature:Z

    .line 192
    invoke-virtual {p1, p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->setPeriodic(Z)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;

    move-result-object p0

    .line 193
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV3;

    move-result-object p0

    return-object p0
.end method
