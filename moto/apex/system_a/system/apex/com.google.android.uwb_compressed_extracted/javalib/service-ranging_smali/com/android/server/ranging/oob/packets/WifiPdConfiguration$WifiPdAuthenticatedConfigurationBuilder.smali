.class public abstract Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$WifiPdAuthenticatedConfigurationBuilder;
.super Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
.source "WifiPdConfiguration.java"


# direct methods
.method protected constructor <init>()V
    .registers 2

    .line 275
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;-><init>()V

    .line 276
    sget-object v0, Lcom/android/server/ranging/oob/packets/PasnMode;->AuthenticatedMode:Lcom/android/server/ranging/oob/packets/PasnMode$AuthenticatedMode;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

    return-void
.end method


# virtual methods
.method public setChannel(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 4

    .line 331
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 330
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_18

    .line 339
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->channel:B

    .line 340
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    return-object p0

    .line 336
    :cond_18
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'channel\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setChannelWidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 325
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 326
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    return-object p0
.end method

.method public setFeature(B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 4

    .line 281
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 280
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_18

    .line 289
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->feature:B

    .line 290
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    return-object p0

    .line 286
    :cond_18
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'feature\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setPeerAddress([B)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 4

    .line 294
    array-length v0, p1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_d

    .line 300
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->peerAddress:[B

    .line 301
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    return-object p0

    .line 297
    :cond_d
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too long for field \'peerAddress\' with length 6"

    const-string v0, "Array "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setPreamble(Lcom/android/server/ranging/oob/packets/PreambleType;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 2

    .line 320
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    .line 321
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    return-object p0
.end method

.method public setRangingInterval(S)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 4

    .line 306
    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, -0x1

    .line 307
    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    .line 305
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_18

    .line 315
    iput-short p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->rangingInterval:S

    .line 316
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    return-object p0

    .line 312
    :cond_18
    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'rangingInterval\' with width 16"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method
