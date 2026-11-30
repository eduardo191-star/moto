.class public final Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
.super Lcom/android/server/ranging/oob/packets/Configuration$UwbConfigurationBuilder;
.source "UwbConfiguration.java"


# instance fields
.field protected address:[B

.field protected channel:B

.field protected configId:B

.field protected countryCode:[B

.field protected deviceMode:Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

.field protected deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

.field protected interval:S

.field protected preambleIndex:B

.field protected sessionId:I

.field protected sessionKey:[B

.field protected slotDuration:B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 271
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Configuration$UwbConfigurationBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 1

    .line 257
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->build()Lcom/android/server/ranging/oob/packets/UwbConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/UwbConfiguration;
    .registers 3

    .line 279
    new-instance v0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;Lcom/android/server/ranging/oob/packets/UwbConfiguration-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setAddress([B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 4

    .line 283
    array-length v0, p1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    .line 289
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->address:[B

    .line 290
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 286
    :cond_b
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too long for field \'address\' with length 2"

    const-string v0, "Array "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setChannel(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 4

    .line 321
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 320
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 329
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->channel:B

    .line 330
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 326
    :cond_16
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

.method public setConfigId(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 4

    .line 307
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 306
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 315
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->configId:B

    .line 316
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 312
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'configId\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setCountryCode([B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 4

    .line 387
    array-length v0, p1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    .line 393
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->countryCode:[B

    .line 394
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 390
    :cond_b
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too long for field \'countryCode\' with length 2"

    const-string v0, "Array "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setDeviceMode(Lcom/android/server/ranging/oob/packets/UwbDeviceMode;)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 2

    .line 403
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->deviceMode:Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

    .line 404
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setDeviceRole(Lcom/android/server/ranging/oob/packets/UwbDeviceRole;)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 2

    .line 398
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    .line 399
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0
.end method

.method public setInterval(S)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 4

    .line 349
    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    .line 348
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 357
    iput-short p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->interval:S

    .line 358
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 354
    :cond_16
    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'interval\' with width 16"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setPreambleIndex(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 4

    .line 335
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 334
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 343
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->preambleIndex:B

    .line 344
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 340
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'preambleIndex\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setSessionId(I)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 3

    const/4 v0, -0x1

    .line 294
    invoke-static {p1, v0}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_e

    .line 301
    iput p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->sessionId:I

    .line 302
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 298
    :cond_e
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'sessionId\' with width 32"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setSessionKey([B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 4

    .line 376
    array-length v0, p1

    const/16 v1, 0xff

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_10

    .line 382
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->sessionKey:[B

    .line 383
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 379
    :cond_10
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for its _size_ or _count_ field with width 8"

    const-string v0, "Value "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setSlotDuration(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;
    .registers 4

    .line 363
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 362
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 371
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->slotDuration:B

    .line 372
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    move-result-object p0

    return-object p0

    .line 368
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'slotDuration\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method
