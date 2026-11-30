.class Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;
.super Ljava/lang/Object;
.source "UwbConfigSelector.java"


# instance fields
.field private final mChannel:I

.field private final mConfigId:I

.field private final mLocalAddress:Landroid/ranging/uwb/UwbAddress;

.field private final mPeerRoles:Ljava/util/Map;

.field private final mPreambleIndex:I

.field private final mRangingUpdateRate:I

.field final synthetic this$0:Lcom/android/server/ranging/uwb/UwbConfigSelector;


# direct methods
.method public static synthetic $r8$lambda$I32yy7XZ8EARZSaG_U4ofnfGLC8(Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/uwb/UwbConfig;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->lambda$getLocalConfigs$0(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/uwb/UwbConfig;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/ranging/uwb/UwbConfigSelector;Ljava/util/Set;)V
    .registers 4

    .line 235
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->this$0:Lcom/android/server/ranging/uwb/UwbConfigSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 236
    invoke-static {}, Landroid/ranging/uwb/UwbAddress;->createRandomShortAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mLocalAddress:Landroid/ranging/uwb/UwbAddress;

    .line 237
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$mselectConfigId(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I

    move-result v0

    iput v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mConfigId:I

    .line 238
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$mselectChannel(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I

    move-result v0

    iput v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mChannel:I

    .line 239
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$mselectPreambleIndex(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I

    move-result v0

    iput v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mPreambleIndex:I

    .line 240
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$mselectRangingUpdateRate(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I

    move-result v0

    iput v0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mRangingUpdateRate:I

    .line 241
    invoke-static {p1, p2}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$mselectPeerRole(Lcom/android/server/ranging/uwb/UwbConfigSelector;Ljava/util/Set;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mPeerRoles:Ljava/util/Map;

    return-void
.end method

.method private synthetic lambda$getLocalConfigs$0(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/uwb/UwbConfig;
    .registers 8

    .line 248
    new-instance v0, Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    new-instance v1, Landroid/ranging/uwb/UwbRangingParams$Builder;

    .line 250
    invoke-virtual {p1}, Landroid/ranging/RangingDevice;->hashCode()I

    move-result v2

    iget v3, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mConfigId:I

    iget-object v4, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mLocalAddress:Landroid/ranging/uwb/UwbAddress;

    iget-object v5, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->this$0:Lcom/android/server/ranging/uwb/UwbConfigSelector;

    invoke-static {v5}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/uwb/UwbConfigSelector;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object v5

    .line 251
    invoke-interface {v5, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/ranging/uwb/UwbAddress;

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/ranging/uwb/UwbRangingParams$Builder;-><init>(IILandroid/ranging/uwb/UwbAddress;Landroid/ranging/uwb/UwbAddress;)V

    iget-object v2, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->this$0:Lcom/android/server/ranging/uwb/UwbConfigSelector;

    .line 252
    invoke-static {v2, p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$mselectSessionKeyInfo(Lcom/android/server/ranging/uwb/UwbConfigSelector;Landroid/ranging/RangingDevice;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/ranging/uwb/UwbRangingParams$Builder;->setSessionKeyInfo([B)Landroid/ranging/uwb/UwbRangingParams$Builder;

    move-result-object v1

    new-instance v2, Landroid/ranging/uwb/UwbComplexChannel$Builder;

    invoke-direct {v2}, Landroid/ranging/uwb/UwbComplexChannel$Builder;-><init>()V

    iget v3, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mChannel:I

    .line 254
    invoke-virtual {v2, v3}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->setChannel(I)Landroid/ranging/uwb/UwbComplexChannel$Builder;

    move-result-object v2

    iget v3, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mPreambleIndex:I

    .line 255
    invoke-virtual {v2, v3}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->setPreambleIndex(I)Landroid/ranging/uwb/UwbComplexChannel$Builder;

    move-result-object v2

    .line 256
    invoke-virtual {v2}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->build()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v2

    .line 253
    invoke-virtual {v1, v2}, Landroid/ranging/uwb/UwbRangingParams$Builder;->setComplexChannel(Landroid/ranging/uwb/UwbComplexChannel;)Landroid/ranging/uwb/UwbRangingParams$Builder;

    move-result-object v1

    iget v2, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mRangingUpdateRate:I

    .line 257
    invoke-virtual {v1, v2}, Landroid/ranging/uwb/UwbRangingParams$Builder;->setRangingUpdateRate(I)Landroid/ranging/uwb/UwbRangingParams$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->this$0:Lcom/android/server/ranging/uwb/UwbConfigSelector;

    invoke-static {v2}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$fgetmMinSlotDurationMs(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I

    move-result v2

    .line 258
    invoke-virtual {v1, v2}, Landroid/ranging/uwb/UwbRangingParams$Builder;->setSlotDuration(I)Landroid/ranging/uwb/UwbRangingParams$Builder;

    move-result-object v1

    .line 259
    invoke-virtual {v1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->build()Landroid/ranging/uwb/UwbRangingParams;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;-><init>(Landroid/ranging/uwb/UwbRangingParams;)V

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->this$0:Lcom/android/server/ranging/uwb/UwbConfigSelector;

    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/uwb/UwbConfigSelector;)Landroid/ranging/SessionConfig;

    move-result-object v1

    .line 260
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->setSessionConfig(Landroid/ranging/SessionConfig;)Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    move-result-object v0

    .line 262
    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mPeerRoles:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Initiator:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;

    if-ne v1, v2, :cond_6b

    const/4 v1, 0x0

    goto :goto_6c

    :cond_6b
    const/4 v1, 0x1

    .line 261
    :goto_6c
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->setDeviceRole(I)Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->this$0:Lcom/android/server/ranging/uwb/UwbConfigSelector;

    invoke-static {p0}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$fgetmPeerAddresses(Lcom/android/server/ranging/uwb/UwbConfigSelector;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    move-result-object p0

    .line 264
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/ranging/uwb/UwbAddress;

    invoke-static {p1, p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->of(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->setPeerAddresses(Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;)Lcom/android/server/ranging/uwb/UwbConfig$Builder;

    move-result-object p0

    .line 265
    invoke-virtual {p0}, Lcom/android/server/ranging/uwb/UwbConfig$Builder;->build()Lcom/android/server/ranging/uwb/UwbConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 3

    .line 247
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 266
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->toImmutableSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    return-object p0
.end method

.method public getPeerConfig(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 5

    .line 270
    new-instance v0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;-><init>()V

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mLocalAddress:Landroid/ranging/uwb/UwbAddress;

    .line 271
    invoke-virtual {v1}, Landroid/ranging/uwb/UwbAddress;->getAddressBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object v0

    .line 272
    invoke-virtual {p1}, Landroid/ranging/RangingDevice;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setSessionId(I)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mConfigId:I

    int-to-byte v1, v1

    .line 273
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setConfigId(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mChannel:I

    int-to-byte v1, v1

    .line 274
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setChannel(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mPreambleIndex:I

    int-to-byte v1, v1

    .line 275
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setPreambleIndex(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mConfigId:I

    .line 276
    invoke-static {v1}, Lcom/android/ranging/uwb/backend/internal/Utils;->getRangingTimingParams(I)Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;

    move-result-object v1

    iget v2, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mRangingUpdateRate:I

    .line 277
    invoke-virtual {v1, v2}, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->getRangingInterval(I)I

    move-result v1

    int-to-short v1, v1

    .line 276
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setInterval(S)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->this$0:Lcom/android/server/ranging/uwb/UwbConfigSelector;

    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$fgetmMinSlotDurationMs(Lcom/android/server/ranging/uwb/UwbConfigSelector;)I

    move-result v1

    int-to-byte v1, v1

    .line 278
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setSlotDuration(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->this$0:Lcom/android/server/ranging/uwb/UwbConfigSelector;

    .line 279
    invoke-static {v1, p1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$mselectSessionKeyInfo(Lcom/android/server/ranging/uwb/UwbConfigSelector;Landroid/ranging/RangingDevice;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setSessionKey([B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->this$0:Lcom/android/server/ranging/uwb/UwbConfigSelector;

    invoke-static {v1}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->-$$Nest$fgetmCountryCode(Lcom/android/server/ranging/uwb/UwbConfigSelector;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 280
    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setCountryCode([B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbConfigSelector$SelectedUwbConfig;->mPeerRoles:Ljava/util/Map;

    .line 281
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setDeviceRole(Lcom/android/server/ranging/oob/packets/UwbDeviceRole;)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    sget-object p1, Lcom/android/server/ranging/oob/packets/UwbDeviceMode;->Controller:Lcom/android/server/ranging/oob/packets/UwbDeviceMode$Controller;

    .line 282
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setDeviceMode(Lcom/android/server/ranging/oob/packets/UwbDeviceMode;)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    .line 283
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/UwbConfiguration;

    move-result-object p0

    return-object p0
.end method
