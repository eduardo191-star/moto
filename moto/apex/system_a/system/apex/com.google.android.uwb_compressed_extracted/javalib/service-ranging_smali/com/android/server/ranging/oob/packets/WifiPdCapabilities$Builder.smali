.class public final Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
.super Lcom/android/server/ranging/oob/packets/Capabilities$WifiPdCapabilitiesBuilder;
.source "WifiPdCapabilities.java"


# instance fields
.field protected address:[B

.field protected authenticatedPasnSupport:Z

.field protected channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

.field protected feature11az:Z

.field protected feature11mc:Z

.field protected maxChannelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

.field protected maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

.field protected minInterval11az:S

.field protected minInterval11mc:S

.field protected unauthenticatedPasnSupport:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 241
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Capabilities$WifiPdCapabilitiesBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Capabilities;
    .registers 1

    .line 228
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;
    .registers 3

    .line 249
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;-><init>(Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;Lcom/android/server/ranging/oob/packets/WifiPdCapabilities-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setAddress([B)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 4

    .line 273
    array-length v0, p1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_b

    .line 279
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->address:[B

    .line 280
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 276
    :cond_b
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too long for field \'address\' with length 6"

    const-string v0, "Array "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setAuthenticatedPasnSupport(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 2

    .line 268
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->authenticatedPasnSupport:Z

    .line 269
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setChannels(Lcom/android/server/ranging/oob/packets/DiscoveryChannels;)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 2

    .line 324
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    .line 325
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setFeature11az(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 2

    .line 258
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->feature11az:Z

    .line 259
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setFeature11mc(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 2

    .line 253
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->feature11mc:Z

    .line 254
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setMaxChannelWidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 2

    .line 319
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->maxChannelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 320
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setMaxPreamble(Lcom/android/server/ranging/oob/packets/PreambleType;)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 2

    .line 314
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    .line 315
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setMinInterval11az(S)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 4

    .line 300
    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, -0x1

    .line 301
    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    .line 299
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 309
    iput-short p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->minInterval11az:S

    .line 310
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 306
    :cond_16
    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'minInterval11az\' with width 16"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setMinInterval11mc(S)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 4

    .line 285
    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, -0x1

    .line 286
    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    .line 284
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 294
    iput-short p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->minInterval11mc:S

    .line 295
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 291
    :cond_16
    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'minInterval11mc\' with width 16"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setUnauthenticatedPasnSupport(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;
    .registers 2

    .line 263
    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->unauthenticatedPasnSupport:Z

    .line 264
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    move-result-object p0

    return-object p0
.end method
