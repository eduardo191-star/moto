.class Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;
.super Ljava/lang/Object;
.source "WifiPdConfigSelector.java"


# instance fields
.field private final mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

.field final synthetic this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;


# direct methods
.method public static synthetic $r8$lambda$4hW5gRYiAnroyOEJDeyGw-g04nU(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/wifipd/WifiPdConfig;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->lambda$getLocalConfigs$0(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/wifipd/WifiPdConfig;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetLocalConfigs(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetPeerConfig(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;)Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->getPeerConfig()Lcom/android/server/ranging/oob/packets/Configuration;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)V
    .registers 2

    .line 213
    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    invoke-direct {p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->getBestPossibleRangingParams()Landroid/ranging/wifi/pd/WifiPdRangingParams;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    return-void
.end method

.method private getBestPossibleRangingParams()Landroid/ranging/wifi/pd/WifiPdRangingParams;
    .registers 3

    .line 219
    new-instance v0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {v1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmLocalMacAddress(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Landroid/net/MacAddress;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;-><init>(Landroid/net/MacAddress;)V

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {v1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmMaxCompatibleChannelWidth(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)I

    move-result v1

    .line 221
    invoke-virtual {v0, v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setChannelWidth(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {v1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmMaxCompatiblePreamble(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)I

    move-result v1

    .line 222
    invoke-virtual {v0, v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setPreambleType(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {v1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmSupports80211az(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Z

    move-result v1

    .line 223
    invoke-virtual {v0, v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setResponder80211azNtbSupported(Z)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object v0

    .line 224
    invoke-direct {p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->selectChannel()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setDiscoveryChannelFrequencyMhz(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    .line 225
    invoke-direct {p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->selectRangingUpdateRate()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setRangingUpdateRate(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    .line 226
    invoke-direct {p0, v0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->selectPasnMode(Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;)V

    .line 227
    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->build()Landroid/ranging/wifi/pd/WifiPdRangingParams;

    move-result-object p0

    return-object p0
.end method

.method private getLocalConfigs(Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 3

    .line 275
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 280
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->toImmutableSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    return-object p0
.end method

.method private getPeerConfig()Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 5

    .line 285
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    invoke-virtual {v0}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getPasnMode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v2, :cond_93

    .line 286
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;-><init>()V

    .line 287
    iget-object v3, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {v3}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmSupports80211az(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Z

    move-result v3

    if-eqz v3, :cond_18

    goto :goto_19

    :cond_18
    move v1, v2

    :goto_19
    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->setFeature(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {v1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmLocalMacAddress(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Landroid/net/MacAddress;

    move-result-object v1

    .line 288
    invoke-virtual {v1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->setPeerAddress([B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 291
    invoke-virtual {v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getRangingUpdateRate()I

    move-result v1

    .line 290
    invoke-static {v1}, Landroid/ranging/wifi/pd/WifiPdConstants;->getIntervalInMs(I)I

    move-result v1

    int-to-short v1, v1

    .line 289
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->setRangingInterval(S)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 293
    invoke-virtual {v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getPreambleType()I

    move-result v1

    int-to-byte v1, v1

    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/PreambleType;->fromByte(B)Lcom/android/server/ranging/oob/packets/PreambleType;

    move-result-object v1

    .line 292
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->setPreamble(Lcom/android/server/ranging/oob/packets/PreambleType;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 295
    invoke-virtual {v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getChannelWidth()I

    move-result v1

    int-to-byte v1, v1

    .line 294
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->setChannelWidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 298
    invoke-virtual {v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getDiscoveryChannelFrequencyMhz()I

    move-result v1

    .line 297
    invoke-static {v1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->convertFrequencyToChannel(I)I

    move-result v1

    int-to-byte v1, v1

    .line 296
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->setChannel(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 300
    invoke-virtual {v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getPassword()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 299
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->setPassword([B)Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 301
    invoke-virtual {p0}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getDeviceIk()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->setDeviceIk([B)Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    move-result-object p0

    .line 302
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;

    move-result-object p0

    return-object p0

    .line 304
    :cond_93
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;-><init>()V

    .line 305
    iget-object v3, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {v3}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmSupports80211az(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Z

    move-result v3

    if-eqz v3, :cond_a1

    goto :goto_a2

    :cond_a1
    move v1, v2

    :goto_a2
    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->setFeature(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {v1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmLocalMacAddress(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Landroid/net/MacAddress;

    move-result-object v1

    .line 306
    invoke-virtual {v1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->setPeerAddress([B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 309
    invoke-virtual {v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getRangingUpdateRate()I

    move-result v1

    .line 308
    invoke-static {v1}, Landroid/ranging/wifi/pd/WifiPdConstants;->getIntervalInMs(I)I

    move-result v1

    int-to-short v1, v1

    .line 307
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->setRangingInterval(S)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 311
    invoke-virtual {v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getPreambleType()I

    move-result v1

    int-to-byte v1, v1

    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/PreambleType;->fromByte(B)Lcom/android/server/ranging/oob/packets/PreambleType;

    move-result-object v1

    .line 310
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->setPreamble(Lcom/android/server/ranging/oob/packets/PreambleType;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 313
    invoke-virtual {v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getChannelWidth()I

    move-result v1

    int-to-byte v1, v1

    .line 312
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->setChannelWidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 316
    invoke-virtual {p0}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getDiscoveryChannelFrequencyMhz()I

    move-result p0

    .line 315
    invoke-static {p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->convertFrequencyToChannel(I)I

    move-result p0

    int-to-byte p0, p0

    .line 314
    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->setChannel(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    .line 317
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private isRangingRateSupportedByCapabilities(I)Z
    .registers 6

    .line 255
    invoke-static {p1}, Landroid/ranging/wifi/pd/WifiPdConstants;->getIntervalInMs(I)I

    move-result p1

    int-to-long v0, p1

    .line 256
    iget-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {p1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmSupports80211az(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Z

    move-result p1

    .line 259
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_1f

    .line 257
    invoke-static {p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmMinRangingInterval11az(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Ljava/time/Duration;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/Duration;->toMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    if-ltz p0, :cond_1e

    return v3

    :cond_1e
    return v2

    .line 259
    :cond_1f
    invoke-static {p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmMinRangingInterval11mc(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Ljava/time/Duration;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/Duration;->toMillis()J

    move-result-wide p0

    cmp-long p0, p0, v0

    if-ltz p0, :cond_2c

    return v3

    :cond_2c
    return v2
.end method

.method private synthetic lambda$getLocalConfigs$0(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/wifipd/WifiPdConfig;
    .registers 5

    .line 275
    new-instance v0, Lcom/android/server/ranging/wifipd/WifiPdConfig;

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->mSelectedParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmSessionConfig(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Landroid/ranging/SessionConfig;

    move-result-object p0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1, p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdConfig;-><init>(ILandroid/ranging/wifi/pd/WifiPdRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;)V

    return-object v0
.end method

.method private selectChannel()I
    .registers 5

    .line 231
    invoke-static {}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$sfgetCHANNEL_PRIORITY_MHZ()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 232
    iget-object v3, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {v3}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmSupportedChannels(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    return v2

    .line 236
    :cond_25
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string v0, "Peers do not have support for the same channel"

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method

.method private selectPasnMode(Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;)V
    .registers 4

    .line 264
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {p0}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmSupportedPasnModes(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Ljava/util/Set;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    const/16 p0, 0x10

    .line 265
    new-array p0, p0, [B

    .line 266
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1, p0}, Ljava/util/Random;->nextBytes([B)V

    .line 267
    invoke-virtual {p1, v0}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setPasnMode(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object p1

    .line 268
    invoke-static {}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$smgenerateRandomPskBytes()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setPassword(Ljava/lang/String;)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    move-result-object p1

    .line 269
    invoke-virtual {p1, p0}, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->setDeviceIk([B)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;

    :cond_2c
    return-void
.end method

.method private selectRangingUpdateRate()I
    .registers 6

    .line 242
    invoke-static {}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$sfgetUPDATE_RATES()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 243
    invoke-direct {p0, v1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->isRangingRateSupportedByCapabilities(I)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector$SelectedWifiPdConfig;->this$0:Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;

    invoke-static {v2}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->-$$Nest$fgetmOobConfig(Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;)Landroid/ranging/oob/OobInitiatorRangingConfig;

    move-result-object v2

    .line 244
    invoke-virtual {v2}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingIntervalRange()Landroid/util/Range;

    move-result-object v2

    .line 245
    invoke-static {v1}, Landroid/ranging/wifi/pd/WifiPdConstants;->getIntervalInMs(I)I

    move-result v3

    int-to-long v3, v3

    invoke-static {v3, v4}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v3

    .line 244
    invoke-virtual {v2, v3}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result v2

    if-eqz v2, :cond_8

    return v1

    .line 249
    :cond_38
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string v0, "Matching update rates not found"

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method
