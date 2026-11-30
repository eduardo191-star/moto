.class public final Lcom/android/server/ranging/oob/packets/UwbCapabilities;
.super Lcom/android/server/ranging/oob/packets/Capabilities;
.source "UwbCapabilities.java"


# instance fields
.field protected final address:[B

.field protected final channels:I

.field protected final configIds:I

.field protected final minInterval:S

.field protected final minSlotDuration:B

.field protected final preambleIndexes:I

.field protected final roles:B


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;)V
    .registers 3

    .line 22
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Capabilities;-><init>(Lcom/android/server/ranging/oob/packets/Capabilities$Builder;)V

    .line 23
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->address:[B

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->address:[B

    .line 24
    iget v0, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->channels:I

    iput v0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->channels:I

    .line 25
    iget v0, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->preambleIndexes:I

    iput v0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->preambleIndexes:I

    .line 26
    iget v0, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->configIds:I

    iput v0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->configIds:I

    .line 27
    iget-short v0, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->minInterval:S

    iput-short v0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minInterval:S

    .line 28
    iget-byte v0, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->minSlotDuration:B

    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minSlotDuration:B

    .line 29
    iget-byte p1, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->roles:B

    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->roles:B

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;Lcom/android/server/ranging/oob/packets/UwbCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;-><init>(Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/16 p0, 0x12

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;
    .registers 6

    .line 46
    new-instance v0, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;-><init>()V

    const/4 v1, 0x2

    .line 48
    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v1, :cond_14

    .line 50
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 52
    :cond_14
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    .line 53
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 54
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setChannels(I)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    .line 55
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 56
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setPreambleIndexes(I)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    .line 57
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 58
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setConfigIds(I)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    .line 59
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    .line 60
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setMinInterval(S)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    .line 61
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 62
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setMinSlotDuration(B)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    .line 63
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    .line 64
    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;->setRoles(B)Lcom/android/server/ranging/oob/packets/UwbCapabilities$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 158
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities;

    const/4 v2, 0x0

    if-eqz v1, :cond_40

    check-cast p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities;

    .line 159
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/Capabilities;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->address:[B

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->address:[B

    .line 160
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_40

    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->channels:I

    iget v3, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->channels:I

    if-ne v1, v3, :cond_40

    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->preambleIndexes:I

    iget v3, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->preambleIndexes:I

    if-ne v1, v3, :cond_40

    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->configIds:I

    iget v3, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->configIds:I

    if-ne v1, v3, :cond_40

    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minInterval:S

    iget-short v3, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minInterval:S

    if-ne v1, v3, :cond_40

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minSlotDuration:B

    iget-byte v3, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minSlotDuration:B

    if-ne v1, v3, :cond_40

    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->roles:B

    iget-byte p1, p1, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->roles:B

    if-ne p0, p1, :cond_40

    return v0

    :cond_40
    return v2
.end method

.method public getAddress()[B
    .registers 1

    .line 93
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->address:[B

    return-object p0
.end method

.method public getChannels()I
    .registers 1

    .line 97
    iget p0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->channels:I

    return p0
.end method

.method public getConfigIds()I
    .registers 1

    .line 105
    iget p0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->configIds:I

    return p0
.end method

.method public getMinInterval()S
    .registers 1

    .line 109
    iget-short p0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minInterval:S

    return p0
.end method

.method public getMinSlotDuration()B
    .registers 1

    .line 113
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minSlotDuration:B

    return p0
.end method

.method public getPreambleIndexes()I
    .registers 1

    .line 101
    iget p0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->preambleIndexes:I

    return p0
.end method

.method public getRoles()B
    .registers 1

    .line 117
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->roles:B

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 171
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 172
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->address:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 173
    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->channels:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 174
    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->preambleIndexes:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 175
    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->configIds:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 176
    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minInterval:S

    invoke-static {v1}, Ljava/lang/Short;->hashCode(S)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 177
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minSlotDuration:B

    invoke-static {v1}, Ljava/lang/Byte;->hashCode(B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 178
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->roles:B

    invoke-static {p0}, Ljava/lang/Byte;->hashCode(B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 5

    .line 70
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    .line 71
    :goto_f
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->address:[B

    array-length v3, v2

    if-ge v1, v3, :cond_1c

    .line 72
    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 74
    :cond_1c
    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->channels:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 75
    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->preambleIndexes:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 76
    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->configIds:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 77
    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minInterval:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 78
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minSlotDuration:B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 79
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->roles:B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 80
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/Capabilities;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ address="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->address:[B

    .line 125
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", channels[32]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->channels:I

    .line 129
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", preambleIndexes[32]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->preambleIndexes:I

    .line 133
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", configIds[32]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->configIds:I

    .line 137
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", minInterval[16]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minInterval:S

    .line 141
    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", minSlotDuration[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->minSlotDuration:B

    .line 145
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", roles[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->roles:B

    .line 149
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 152
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->fieldWidth()I

    move-result v1

    .line 122
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/Capabilities;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 1

    .line 0
    const/16 p0, 0x14

    return p0
.end method
