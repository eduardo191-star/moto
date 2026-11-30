.class public Lcom/android/server/ranging/uwb/UwbConfig;
.super Ljava/lang/Object;
.source "UwbConfig.java"

# interfaces
.implements Lcom/android/server/ranging/session/ConfigurationManager$MulticastTechnologyConfig;


# instance fields
.field private final mDeviceRole:I

.field private final mParameters:Landroid/ranging/uwb/UwbRangingParams;

.field private final mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method public static synthetic $r8$lambda$Ypt0dcskIvtwcyQm1Q5CoVkQrV8(Landroid/ranging/uwb/UwbAddress;)Lcom/android/ranging/uwb/backend/internal/UwbAddress;
    .registers 1

    .line 146
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbAddress;->getAddressBytes()[B

    move-result-object p0

    .line 145
    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->fromBytes([B)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(Lcom/android/server/ranging/uwb/UwbConfig$Builder;)V
    .registers 3

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->-$$Nest$fgetmParameters(Lcom/android/server/ranging/uwb/UwbConfig$Builder;)Landroid/ranging/uwb/UwbRangingParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    .line 68
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->-$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/uwb/UwbConfig$Builder;)Landroid/ranging/SessionConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 69
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->-$$Nest$fgetmDeviceRole(Lcom/android/server/ranging/uwb/UwbConfig$Builder;)I

    move-result v0

    iput v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mDeviceRole:I

    .line 70
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->-$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/uwb/UwbConfig$Builder;)Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/uwb/UwbConfig$Builder;Lcom/android/server/ranging/uwb/UwbConfig-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbConfig;-><init>(Lcom/android/server/ranging/uwb/UwbConfig$Builder;)V

    return-void
.end method

.method public static toBackend(Landroid/ranging/uwb/UwbAddress;)Lcom/android/ranging/uwb/backend/internal/UwbAddress;
    .registers 1

    .line 188
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbAddress;->getAddressBytes()[B

    move-result-object p0

    .line 187
    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->fromBytes([B)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p0

    return-object p0
.end method

.method public static toBackend(Landroid/ranging/uwb/UwbComplexChannel;)Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;
    .registers 3

    .line 180
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    .line 181
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbComplexChannel;->getChannel()I

    move-result v1

    invoke-virtual {p0}, Landroid/ranging/uwb/UwbComplexChannel;->getPreambleIndex()I

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;-><init>(II)V

    return-object v0
.end method

.method public static toBackend(Landroid/ranging/DataNotificationConfig;)Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;
    .registers 3

    .line 170
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;

    invoke-direct {v0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;-><init>()V

    .line 171
    invoke-virtual {p0}, Landroid/ranging/DataNotificationConfig;->getNotificationConfigType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->setRangeDataConfigType(I)Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;

    move-result-object v0

    .line 172
    invoke-virtual {p0}, Landroid/ranging/DataNotificationConfig;->getProximityNearCm()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->setNtfProximityNear(I)Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;

    move-result-object v0

    .line 173
    invoke-virtual {p0}, Landroid/ranging/DataNotificationConfig;->getProximityFarCm()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->setNtfProximityFar(I)Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;

    move-result-object p0

    .line 174
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->build()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public asBackendParameters(Landroid/ranging/DataNotificationConfig;)Lcom/android/ranging/uwb/backend/internal/RangingParameters;
    .registers 16

    .line 141
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    .line 142
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->values()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v0

    .line 143
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/uwb/UwbConfig$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/ranging/uwb/UwbConfig$$ExternalSyntheticLambda0;-><init>()V

    .line 144
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 147
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/util/List;

    .line 148
    new-instance v1, Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    .line 149
    invoke-virtual {v0}, Landroid/ranging/uwb/UwbRangingParams;->getConfigId()I

    move-result v2

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    .line 150
    invoke-virtual {v0}, Landroid/ranging/uwb/UwbRangingParams;->getSessionId()I

    move-result v3

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    .line 151
    invoke-virtual {v0}, Landroid/ranging/uwb/UwbRangingParams;->getSubSessionId()I

    move-result v4

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    .line 152
    invoke-virtual {v0}, Landroid/ranging/uwb/UwbRangingParams;->getSessionKeyInfo()[B

    move-result-object v5

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    .line 153
    invoke-virtual {v0}, Landroid/ranging/uwb/UwbRangingParams;->getSubSessionKeyInfo()[B

    move-result-object v6

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    .line 154
    invoke-virtual {v0}, Landroid/ranging/uwb/UwbRangingParams;->getComplexChannel()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/ranging/uwb/UwbConfig;->toBackend(Landroid/ranging/uwb/UwbComplexChannel;)Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object v7

    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    .line 156
    invoke-virtual {v0}, Landroid/ranging/uwb/UwbRangingParams;->getRangingUpdateRate()I

    move-result v9

    .line 157
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfig;->toBackend(Landroid/ranging/DataNotificationConfig;)Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object v10

    iget-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    .line 158
    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getSlotDuration()I

    move-result v11

    iget-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 160
    invoke-virtual {p1}, Landroid/ranging/SessionConfig;->isAngleOfArrivalNeeded()Z

    move-result p1

    xor-int/lit8 v12, p1, 0x1

    new-instance p1, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;

    invoke-direct {p1}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;-><init>()V

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 162
    invoke-virtual {p0}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result p0

    .line 161
    invoke-virtual {p1, p0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;->setRangeMaxNumberOfMeasurements(I)Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;

    move-result-object p0

    .line 163
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;->build()Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    move-result-object v13

    invoke-direct/range {v1 .. v13}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;-><init>(III[B[BLcom/android/ranging/uwb/backend/internal/UwbComplexChannel;Ljava/util/List;ILcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;IZLcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 245
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/uwb/UwbConfig;

    const/4 v2, 0x0

    if-eqz v1, :cond_30

    check-cast p1, Lcom/android/server/ranging/uwb/UwbConfig;

    .line 246
    iget v1, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mDeviceRole:I

    iget v3, p1, Lcom/android/server/ranging/uwb/UwbConfig;->mDeviceRole:I

    if-ne v1, v3, :cond_30

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object v3, p1, Lcom/android/server/ranging/uwb/UwbConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    iget-object v3, p1, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    .line 247
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    iget-object p1, p1, Lcom/android/server/ranging/uwb/UwbConfig;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    .line 248
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    return v0

    :cond_30
    return v2
.end method

.method public getDeviceRole()I
    .registers 1

    .line 123
    iget p0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mDeviceRole:I

    return p0
.end method

.method public getParameters()Landroid/ranging/uwb/UwbRangingParams;
    .registers 1

    .line 93
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    return-object p0
.end method

.method public getPeerAddresses()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;
    .registers 1

    .line 131
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    return-object p0
.end method

.method public getPeerDevices()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->keySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public getRangingInterval()Ljava/time/Duration;
    .registers 4

    .line 98
    invoke-virtual {p0}, Lcom/android/server/ranging/uwb/UwbConfig;->getParameters()Landroid/ranging/uwb/UwbRangingParams;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/uwb/UwbRangingParams;->getRangingUpdateRate()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v1, :cond_39

    if-eq v0, v2, :cond_32

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2a

    .line 111
    invoke-virtual {p0}, Lcom/android/server/ranging/uwb/UwbConfig;->getParameters()Landroid/ranging/uwb/UwbRangingParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getConfigId()I

    move-result p0

    const/4 v0, 0x6

    if-ne p0, v0, :cond_23

    const-wide/16 v0, 0x60

    .line 112
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    :cond_23
    const-wide/16 v0, 0x78

    .line 114
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 117
    :cond_2a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown update rate"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_32
    const-wide/16 v0, 0x258

    .line 109
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 100
    :cond_39
    invoke-virtual {p0}, Lcom/android/server/ranging/uwb/UwbConfig;->getParameters()Landroid/ranging/uwb/UwbRangingParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getConfigId()I

    move-result p0

    if-eq p0, v2, :cond_51

    const/4 v0, 0x4

    if-eq p0, v0, :cond_51

    const/4 v0, 0x5

    if-ne p0, v0, :cond_4a

    goto :goto_51

    :cond_4a
    const-wide/16 v0, 0xf0

    .line 106
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    :cond_51
    :goto_51
    const-wide/16 v0, 0xc8

    .line 104
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public getSessionConfig()Landroid/ranging/SessionConfig;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method public getTechnology()Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 75
    sget-object p0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 254
    iget-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    iget v2, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mDeviceRole:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbConfig{mParameters="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mParameters:Landroid/ranging/uwb/UwbRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSessionConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDeviceRole="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mDeviceRole:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPeerAddresses="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfig;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
