.class public final Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;
.super Lcom/android/server/ranging/oob/packets/Capabilities$UwbCapabilitiesBuilder;
.source "UwbCapabilities.java"


# instance fields
.field protected address:[B

.field protected channels:I

.field protected configIds:I

.field protected minInterval:S

.field protected minSlotDuration:B

.field protected preambleIndexes:I

.field protected roles:B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 192
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Capabilities$UwbCapabilitiesBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/android/server/ranging/oob/packets/Capabilities;
    .registers 1

    .line 182
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->build()Lcom/android/server/ranging/oob/packets/UwbCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/android/server/ranging/oob/packets/UwbCapabilities;
    .registers 3

    .line 200
    new-instance v0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;-><init>(Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;Lcom/android/server/ranging/oob/packets/UwbCapabilities-IA;)V

    return-object v0
.end method

.method protected self()Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public setAddress([B)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;
    .registers 4

    .line 204
    array-length v0, p1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    .line 210
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->address:[B

    .line 211
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 207
    :cond_b
    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too long for field \'address\' with length 2"

    const-string v0, "Array "

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setChannels(I)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;
    .registers 3

    const/4 v0, -0x1

    .line 215
    invoke-static {p1, v0}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_e

    .line 222
    iput p1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->channels:I

    .line 223
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 219
    :cond_e
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'channels\' with width 32"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setConfigIds(I)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;
    .registers 3

    const/4 v0, -0x1

    .line 239
    invoke-static {p1, v0}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_e

    .line 246
    iput p1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->configIds:I

    .line 247
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 243
    :cond_e
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'configIds\' with width 32"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setMinInterval(S)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;
    .registers 4

    .line 252
    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    .line 251
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 260
    iput-short p1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->minInterval:S

    .line 261
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 257
    :cond_16
    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'minInterval\' with width 16"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setMinSlotDuration(B)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;
    .registers 4

    .line 266
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    .line 265
    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 274
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->minSlotDuration:B

    .line 275
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 271
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'minSlotDuration\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setPreambleIndexes(I)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;
    .registers 3

    const/4 v0, -0x1

    .line 227
    invoke-static {p1, v0}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_e

    .line 234
    iput p1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->preambleIndexes:I

    .line 235
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 231
    :cond_e
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'preambleIndexes\' with width 32"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setRoles(B)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;
    .registers 4

    .line 279
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-gtz v0, :cond_16

    .line 287
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->roles:B

    .line 288
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->self()Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    move-result-object p0

    return-object p0

    .line 284
    :cond_16
    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " is too wide for field \'roles\' with width 8"

    const-string v0, "Value 0x"

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method
