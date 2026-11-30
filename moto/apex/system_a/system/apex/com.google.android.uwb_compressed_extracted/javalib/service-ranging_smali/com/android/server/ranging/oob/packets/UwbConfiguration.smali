.class public final Lcom/android/server/ranging/oob/packets/UwbConfiguration;
.super Lcom/android/server/ranging/oob/packets/Configuration;
.source "UwbConfiguration.java"


# instance fields
.field protected final address:[B

.field protected final channel:B

.field protected final configId:B

.field protected final countryCode:[B

.field protected final deviceMode:Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

.field protected final deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

.field protected final interval:S

.field protected final preambleIndex:B

.field protected final sessionId:I

.field protected final sessionKey:[B

.field protected final slotDuration:B


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;)V
    .registers 3

    .line 26
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Configuration;-><init>(Lcom/android/server/ranging/oob/packets/Configuration$Builder;)V

    .line 27
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->address:[B

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->address:[B

    .line 28
    iget v0, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->sessionId:I

    iput v0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionId:I

    .line 29
    iget-byte v0, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->configId:B

    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->configId:B

    .line 30
    iget-byte v0, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->channel:B

    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->channel:B

    .line 31
    iget-byte v0, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->preambleIndex:B

    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->preambleIndex:B

    .line 32
    iget-short v0, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->interval:S

    iput-short v0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->interval:S

    .line 33
    iget-byte v0, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->slotDuration:B

    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->slotDuration:B

    .line 34
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->sessionKey:[B

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionKey:[B

    .line 35
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->countryCode:[B

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->countryCode:[B

    .line 36
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    .line 37
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->deviceMode:Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceMode:Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;Lcom/android/server/ranging/oob/packets/UwbConfiguration-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 124
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionKey:[B

    array-length p0, p0

    add-int/lit8 p0, p0, 0x11

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Configuration$Builder;
    .registers 8

    .line 54
    new-instance v0, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;-><init>()V

    const/4 v1, 0x2

    .line 56
    new-array v2, v1, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_a
    if-ge v4, v1, :cond_15

    .line 58
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    aput-byte v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 60
    :cond_15
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    .line 61
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 62
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setSessionId(I)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    .line 63
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 64
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setConfigId(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    .line 65
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 66
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setChannel(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    .line 67
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 68
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setPreambleIndex(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    .line 69
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    .line 70
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setInterval(S)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    .line 71
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 72
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setSlotDuration(B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    .line 73
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 76
    new-array v4, v2, [B

    move v5, v3

    :goto_49
    if-ge v5, v2, :cond_54

    .line 78
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v6

    aput-byte v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_49

    .line 80
    :cond_54
    invoke-virtual {v0, v4}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setSessionKey([B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    .line 82
    new-array v2, v1, [B

    :goto_59
    if-ge v3, v1, :cond_64

    .line 84
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_59

    .line 86
    :cond_64
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setCountryCode([B)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    .line 87
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 88
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->fromByte(B)Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setDeviceRole(Lcom/android/server/ranging/oob/packets/UwbDeviceRole;)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    .line 89
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    .line 90
    invoke-static {p0}, Lcom/android/server/ranging/oob/packets/UwbDeviceMode;->fromByte(B)Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;->setDeviceMode(Lcom/android/server/ranging/oob/packets/UwbDeviceMode;)Lcom/android/server/ranging/oob/packets/UwbConfiguration$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 225
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;

    const/4 v2, 0x0

    if-eqz v1, :cond_68

    check-cast p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;

    .line 226
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/Configuration;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_68

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->address:[B

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->address:[B

    .line 227
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_68

    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionId:I

    iget v3, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionId:I

    if-ne v1, v3, :cond_68

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->configId:B

    iget-byte v3, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->configId:B

    if-ne v1, v3, :cond_68

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->channel:B

    iget-byte v3, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->channel:B

    if-ne v1, v3, :cond_68

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->preambleIndex:B

    iget-byte v3, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->preambleIndex:B

    if-ne v1, v3, :cond_68

    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->interval:S

    iget-short v3, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->interval:S

    if-ne v1, v3, :cond_68

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->slotDuration:B

    iget-byte v3, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->slotDuration:B

    if-ne v1, v3, :cond_68

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionKey:[B

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionKey:[B

    .line 234
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_68

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->countryCode:[B

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->countryCode:[B

    .line 235
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_68

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    .line 236
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_68

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceMode:Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceMode:Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

    .line 237
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_68

    return v0

    :cond_68
    return v2
.end method

.method public getAddress()[B
    .registers 1

    .line 128
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->address:[B

    return-object p0
.end method

.method public getChannel()B
    .registers 1

    .line 140
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->channel:B

    return p0
.end method

.method public getConfigId()B
    .registers 1

    .line 136
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->configId:B

    return p0
.end method

.method public getDeviceRole()Lcom/android/server/ranging/oob/packets/UwbDeviceRole;
    .registers 1

    .line 164
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    return-object p0
.end method

.method public getInterval()S
    .registers 1

    .line 148
    iget-short p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->interval:S

    return p0
.end method

.method public getPreambleIndex()B
    .registers 1

    .line 144
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->preambleIndex:B

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 132
    iget p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionId:I

    return p0
.end method

.method public getSessionKey()[B
    .registers 1

    .line 156
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionKey:[B

    return-object p0
.end method

.method public getSlotDuration()B
    .registers 1

    .line 152
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->slotDuration:B

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 242
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 243
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->address:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 244
    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionId:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 245
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->configId:B

    invoke-static {v1}, Ljava/lang/Byte;->hashCode(B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 246
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->channel:B

    invoke-static {v1}, Ljava/lang/Byte;->hashCode(B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 247
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->preambleIndex:B

    invoke-static {v1}, Ljava/lang/Byte;->hashCode(B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 248
    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->interval:S

    invoke-static {v1}, Ljava/lang/Short;->hashCode(S)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 249
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->slotDuration:B

    invoke-static {v1}, Ljava/lang/Byte;->hashCode(B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 250
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionKey:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 251
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->countryCode:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 252
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 253
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceMode:Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 6

    .line 96
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 97
    :goto_10
    iget-object v3, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->address:[B

    array-length v4, v3

    if-ge v2, v4, :cond_1d

    .line 98
    aget-byte v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 100
    :cond_1d
    iget v2, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionId:I

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 101
    iget-byte v2, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->configId:B

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 102
    iget-byte v2, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->channel:B

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 103
    iget-byte v2, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->preambleIndex:B

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 104
    iget-short v2, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->interval:S

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 105
    iget-byte v2, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->slotDuration:B

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 106
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionKey:[B

    array-length v2, v2

    int-to-byte v2, v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move v2, v1

    .line 107
    :goto_43
    iget-object v3, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionKey:[B

    array-length v4, v3

    if-ge v2, v4, :cond_50

    .line 108
    aget-byte v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    .line 110
    :cond_50
    :goto_50
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->countryCode:[B

    array-length v3, v2

    if-ge v1, v3, :cond_5d

    .line 111
    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_50

    .line 113
    :cond_5d
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 114
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceMode:Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/UwbDeviceMode;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 115
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/Configuration;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ address="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->address:[B

    .line 176
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId[32]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionId:I

    .line 180
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", configId[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->configId:B

    .line 184
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", channel[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->channel:B

    .line 188
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", preambleIndex[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->preambleIndex:B

    .line 192
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", interval[16]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->interval:S

    .line 196
    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", slotDuration[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->slotDuration:B

    .line 200
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", sessionKeySize[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionKey:[B

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x8

    .line 204
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", sessionKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->sessionKey:[B

    .line 207
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", countryCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->countryCode:[B

    .line 210
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", deviceRole[8]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceRole:Lcom/android/server/ranging/oob/packets/UwbDeviceRole;

    .line 213
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", deviceMode[8]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->deviceMode:Lcom/android/server/ranging/oob/packets/UwbDeviceMode;

    .line 216
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 219
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->fieldWidth()I

    move-result v1

    .line 173
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/Configuration;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 2

    .line 120
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->width()I

    move-result v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/UwbConfiguration;->fieldWidth()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
