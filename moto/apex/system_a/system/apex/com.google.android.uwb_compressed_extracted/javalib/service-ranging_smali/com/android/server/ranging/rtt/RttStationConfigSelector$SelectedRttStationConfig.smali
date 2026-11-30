.class Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;
.super Ljava/lang/Object;
.source "RttStationConfigSelector.java"


# instance fields
.field private final mRangingUpdateRate:I

.field final synthetic this$0:Lcom/android/server/ranging/rtt/RttStationConfigSelector;


# direct methods
.method public static synthetic $r8$lambda$bOB4GhvuCatWGxOGtkiV87v-yZo(Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/rtt/RttConfig;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;->lambda$getLocalConfigs$1(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/rtt/RttConfig;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sTKLEYktUmSzBixj29vlPR1Fkgs()Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;
    .registers 3

    .line 138
    new-instance v0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string v1, "Configured ranging interval range is incompatible with Wifi RTT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method constructor <init>(Lcom/android/server/ranging/rtt/RttStationConfigSelector;)V
    .registers 3

    .line 135
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;->this$0:Lcom/android/server/ranging/rtt/RttStationConfigSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->-$$Nest$fgetmOobConfig(Lcom/android/server/ranging/rtt/RttStationConfigSelector;)Landroid/ranging/oob/OobInitiatorRangingConfig;

    move-result-object p1

    .line 137
    invoke-virtual {p1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object p1

    sget-object v0, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->RTT_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    .line 136
    invoke-static {p1, v0}, Lcom/android/server/ranging/common/ConfigurationUtils;->getUpdateRateFromDurationRange(Landroid/util/Range;Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig$$ExternalSyntheticLambda2;-><init>()V

    .line 138
    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;->mRangingUpdateRate:I

    return-void
.end method

.method private synthetic lambda$getLocalConfigs$1(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/rtt/RttConfig;
    .registers 2

    .line 146
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;->this$0:Lcom/android/server/ranging/rtt/RttStationConfigSelector;

    invoke-static {p0}, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->-$$Nest$fgetmRangingDevices(Lcom/android/server/ranging/rtt/RttStationConfigSelector;)Ljava/util/Map;

    move-result-object p0

    .line 147
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 3

    .line 145
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig;)V

    .line 146
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 151
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->toImmutableSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    return-object p0
.end method

.method public getPeerConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 2

    .line 157
    new-instance p0, Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;-><init>()V

    const/4 p1, 0x4

    .line 158
    invoke-static {p1}, Lcom/android/server/ranging/oob/packets/Technology;->Reserved(B)Lcom/android/server/ranging/oob/packets/Technology$Reserved;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;->setTechnology(Lcom/android/server/ranging/oob/packets/Technology;)Lcom/android/server/ranging/oob/packets/Configuration$Builder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;

    const/4 p1, 0x0

    new-array p1, p1, [B

    .line 159
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;->setPayload([B)Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;

    move-result-object p0

    .line 160
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/UnknownConfiguration;

    move-result-object p0

    return-object p0
.end method
