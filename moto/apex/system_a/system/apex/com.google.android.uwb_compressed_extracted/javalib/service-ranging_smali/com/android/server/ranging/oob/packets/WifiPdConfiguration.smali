.class public abstract Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;
.super Lcom/android/server/ranging/oob/packets/Configuration;
.source "WifiPdConfiguration.java"


# instance fields
.field protected final channel:B

.field protected final channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

.field protected final feature:B

.field protected final pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

.field protected final peerAddress:[B

.field protected final preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

.field protected final rangingInterval:S


# direct methods
.method protected constructor <init>(Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;)V
    .registers 3

    .line 23
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Configuration;-><init>(Lcom/android/server/ranging/oob/packets/Configuration$Builder;)V

    .line 24
    iget-byte v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->feature:B

    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->feature:B

    .line 25
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->peerAddress:[B

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->peerAddress:[B

    .line 26
    iget-short v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->rangingInterval:S

    iput-short v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->rangingInterval:S

    .line 27
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    .line 28
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 29
    iget-byte v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->channel:B

    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channel:B

    .line 30
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/16 p0, 0xd

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Configuration$Builder;
    .registers 11

    .line 34
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/4 v1, 0x6

    .line 37
    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_13

    .line 39
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 41
    :cond_13
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    .line 43
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    .line 44
    invoke-static {v3}, Lcom/android/server/ranging/oob/packets/PreambleType;->fromByte(B)Lcom/android/server/ranging/oob/packets/PreambleType;

    move-result-object v3

    .line 45
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    .line 46
    invoke-static {v4}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    move-result-object v4

    .line 47
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    .line 49
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v6

    .line 50
    invoke-static {v6}, Lcom/android/server/ranging/oob/packets/PasnMode;->fromByte(B)Lcom/android/server/ranging/oob/packets/PasnMode;

    move-result-object v6

    .line 52
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v8

    add-int/lit8 v8, v8, -0xd

    invoke-virtual {p0, v7, v8}, Ljava/nio/ByteBuffer;->slice(II)Ljava/nio/ByteBuffer;

    move-result-object v7

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 53
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v8

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->limit()I

    move-result v9

    add-int/2addr v8, v9

    invoke-virtual {p0, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 55
    sget-object p0, Lcom/android/server/ranging/oob/packets/PasnMode;->AuthenticatedMode:Lcom/android/server/ranging/oob/packets/PasnMode$AuthenticatedMode;

    invoke-virtual {v6, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_60

    .line 56
    invoke-static {v7}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    goto :goto_6c

    .line 57
    :cond_60
    sget-object p0, Lcom/android/server/ranging/oob/packets/PasnMode;->UnauthenticatedMode:Lcom/android/server/ranging/oob/packets/PasnMode$UnauthenticatedMode;

    invoke-virtual {v6, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7b

    .line 58
    invoke-static {v7}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;

    move-result-object p0

    .line 63
    :goto_6c
    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->feature:B

    .line 64
    iput-object v2, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->peerAddress:[B

    .line 65
    iput-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->rangingInterval:S

    .line 66
    iput-object v3, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    .line 67
    iput-object v4, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 68
    iput-byte v5, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->channel:B

    .line 69
    iput-object v6, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;->pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

    return-object p0

    .line 60
    :cond_7b
    const-string p0, "Provided bytes do not decode into any child of WifiPdConfiguration"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 165
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;

    const/4 v2, 0x0

    if-eqz v1, :cond_46

    check-cast p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;

    .line 166
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->feature:B

    iget-byte v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->feature:B

    if-ne v1, v3, :cond_46

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->peerAddress:[B

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->peerAddress:[B

    .line 167
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_46

    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->rangingInterval:S

    iget-short v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->rangingInterval:S

    if-ne v1, v3, :cond_46

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    .line 169
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 170
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channel:B

    iget-byte v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channel:B

    if-ne v1, v3, :cond_46

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

    .line 172
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_46

    return v0

    :cond_46
    return v2
.end method

.method public getChannel()B
    .registers 1

    .line 120
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channel:B

    return p0
.end method

.method public getChannelWidth()Lcom/android/server/ranging/oob/packets/WifiBandwidth;
    .registers 1

    .line 116
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    return-object p0
.end method

.method public getPeerAddress()[B
    .registers 1

    .line 104
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->peerAddress:[B

    return-object p0
.end method

.method public getPreamble()Lcom/android/server/ranging/oob/packets/PreambleType;
    .registers 1

    .line 112
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    return-object p0
.end method

.method public getRangingInterval()S
    .registers 1

    .line 108
    iget-short p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->rangingInterval:S

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 177
    iget-byte v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->feature:B

    invoke-static {v0}, Ljava/lang/Byte;->hashCode(B)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 178
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->peerAddress:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 179
    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->rangingInterval:S

    invoke-static {v1}, Ljava/lang/Short;->hashCode(S)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 180
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 181
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 182
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channel:B

    invoke-static {v1}, Ljava/lang/Byte;->hashCode(B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 183
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method protected toBytes(Ljava/nio/ByteBuffer;)[B
    .registers 6

    .line 74
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 76
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->fieldWidth()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 77
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->feature:B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 78
    :goto_1c
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->peerAddress:[B

    array-length v3, v2

    if-ge v1, v3, :cond_29

    .line 79
    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    .line 81
    :cond_29
    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->rangingInterval:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 82
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/PreambleType;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 83
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 84
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channel:B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 85
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/PasnMode;->toByte()B

    move-result p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 86
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 87
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method protected toString(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 129
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "{ feature[8]=0x"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->feature:B

    .line 133
    invoke-static {v0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", peerAddress="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->peerAddress:[B

    .line 136
    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", rangingInterval[16]=0x"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->rangingInterval:S

    .line 140
    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", preamble[8]="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    .line 143
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", channelWidth[8]="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 146
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", channel[8]=0x"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->channel:B

    .line 150
    invoke-static {v0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", pasnMode[8]="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

    .line 153
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", payload="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", }"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 159
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->fieldWidth()I

    move-result p2

    .line 129
    invoke-super {p0, p1, p2}, Lcom/android/server/ranging/oob/packets/Configuration;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected width()I
    .registers 2

    .line 92
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->width()I

    move-result v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->fieldWidth()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
