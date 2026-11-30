.class public final Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;
.super Lcom/android/server/ranging/oob/packets/Capabilities;
.source "WifiPdCapabilities.java"


# instance fields
.field protected final address:[B

.field protected final authenticatedPasnSupport:Z

.field protected final channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

.field protected final feature11az:Z

.field protected final feature11mc:Z

.field protected final maxChannelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

.field protected final maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

.field protected final minInterval11az:S

.field protected final minInterval11mc:S

.field protected final unauthenticatedPasnSupport:Z


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;)V
    .registers 3

    .line 25
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Capabilities;-><init>(Lcom/android/server/ranging/oob/packets/Capabilities$Builder;)V

    .line 26
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->feature11mc:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11mc:Z

    .line 27
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->feature11az:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11az:Z

    .line 28
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->unauthenticatedPasnSupport:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->unauthenticatedPasnSupport:Z

    .line 29
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->authenticatedPasnSupport:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->authenticatedPasnSupport:Z

    .line 30
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->address:[B

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->address:[B

    .line 31
    iget-short v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->minInterval11mc:S

    iput-short v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11mc:S

    .line 32
    iget-short v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->minInterval11az:S

    iput-short v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11az:S

    .line 33
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    .line 34
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->maxChannelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxChannelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 35
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;Lcom/android/server/ranging/oob/packets/WifiPdCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;-><init>(Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/16 p0, 0x10

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;
    .registers 6

    .line 52
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;-><init>()V

    .line 53
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 54
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    const/4 v3, 0x1

    and-int/2addr v2, v3

    int-to-byte v2, v2

    const/4 v4, 0x0

    if-eqz v2, :cond_15

    move v2, v3

    goto :goto_16

    :cond_15
    move v2, v4

    :goto_16
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setFeature11mc(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    .line 55
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    ushr-int/2addr v1, v3

    and-int/2addr v1, v3

    int-to-byte v1, v1

    if-eqz v1, :cond_24

    move v1, v3

    goto :goto_25

    :cond_24
    move v1, v4

    :goto_25
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setFeature11az(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    .line 56
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 57
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    and-int/2addr v2, v3

    int-to-byte v2, v2

    if-eqz v2, :cond_36

    move v2, v3

    goto :goto_37

    :cond_36
    move v2, v4

    :goto_37
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setUnauthenticatedPasnSupport(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    .line 58
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    ushr-int/2addr v1, v3

    and-int/2addr v1, v3

    int-to-byte v1, v1

    if-eqz v1, :cond_44

    goto :goto_45

    :cond_44
    move v3, v4

    :goto_45
    invoke-virtual {v0, v3}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setAuthenticatedPasnSupport(Z)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    const/4 v1, 0x6

    .line 60
    new-array v2, v1, [B

    :goto_4b
    if-ge v4, v1, :cond_56

    .line 62
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    aput-byte v3, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_4b

    .line 64
    :cond_56
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    .line 65
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    .line 66
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setMinInterval11mc(S)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    .line 67
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    .line 68
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setMinInterval11az(S)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    .line 69
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 70
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/PreambleType;->fromByte(B)Lcom/android/server/ranging/oob/packets/PreambleType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setMaxPreamble(Lcom/android/server/ranging/oob/packets/PreambleType;)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    .line 71
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 72
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setMaxChannelWidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    .line 74
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    move-result-object v1

    .line 75
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;->setChannels(Lcom/android/server/ranging/oob/packets/DiscoveryChannels;)Lcom/android/server/ranging/oob/packets/WifiPdCapabilities$Builder;

    .line 76
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->width()I

    move-result v1

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 198
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;

    const/4 v2, 0x0

    if-eqz v1, :cond_5e

    check-cast p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;

    .line 199
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/Capabilities;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5e

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11mc:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11mc:Z

    if-ne v1, v3, :cond_5e

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11az:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11az:Z

    if-ne v1, v3, :cond_5e

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->unauthenticatedPasnSupport:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->unauthenticatedPasnSupport:Z

    if-ne v1, v3, :cond_5e

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->authenticatedPasnSupport:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->authenticatedPasnSupport:Z

    if-ne v1, v3, :cond_5e

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->address:[B

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->address:[B

    .line 204
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_5e

    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11mc:S

    iget-short v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11mc:S

    if-ne v1, v3, :cond_5e

    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11az:S

    iget-short v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11az:S

    if-ne v1, v3, :cond_5e

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    .line 207
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5e

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxChannelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxChannelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 208
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5e

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    .line 209
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5e

    return v0

    :cond_5e
    return v2
.end method

.method public getAuthenticatedPasnSupport()Z
    .registers 1

    .line 122
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->authenticatedPasnSupport:Z

    return p0
.end method

.method public getChannels()Lcom/android/server/ranging/oob/packets/DiscoveryChannels;
    .registers 1

    .line 146
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    return-object p0
.end method

.method public getFeature11az()Z
    .registers 1

    .line 114
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11az:Z

    return p0
.end method

.method public getMaxPreamble()Lcom/android/server/ranging/oob/packets/PreambleType;
    .registers 1

    .line 138
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    return-object p0
.end method

.method public getMinInterval11az()S
    .registers 1

    .line 134
    iget-short p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11az:S

    return p0
.end method

.method public getMinInterval11mc()S
    .registers 1

    .line 130
    iget-short p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11mc:S

    return p0
.end method

.method public getUnauthenticatedPasnSupport()Z
    .registers 1

    .line 118
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->unauthenticatedPasnSupport:Z

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 214
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 215
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11mc:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 216
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11az:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 217
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->unauthenticatedPasnSupport:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 218
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->authenticatedPasnSupport:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 219
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->address:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 220
    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11mc:S

    invoke-static {v1}, Ljava/lang/Short;->hashCode(S)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 221
    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11az:S

    invoke-static {v1}, Ljava/lang/Short;->hashCode(S)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 222
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 223
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxChannelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 224
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 5

    .line 82
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 83
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11mc:Z

    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11az:Z

    shl-int/lit8 v2, v2, 0x1

    or-int/2addr v1, v2

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 86
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->unauthenticatedPasnSupport:Z

    .line 87
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->authenticatedPasnSupport:Z

    shl-int/lit8 v2, v2, 0x1

    or-int/2addr v1, v2

    int-to-byte v1, v1

    .line 84
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 89
    :goto_25
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->address:[B

    array-length v3, v2

    if-ge v1, v3, :cond_32

    .line 90
    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    .line 92
    :cond_32
    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11mc:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 93
    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11az:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 94
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/PreambleType;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 95
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxChannelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 96
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->toBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 97
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/Capabilities;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ feature11mc[1]="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 154
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11mc:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", feature11az[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->feature11az:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reserved[6]=..., unauthenticatedPasnSupport[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->unauthenticatedPasnSupport:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", authenticatedPasnSupport[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->authenticatedPasnSupport:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reserved[6]=..., address="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->address:[B

    .line 172
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", minInterval11mc[16]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11mc:S

    .line 176
    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", minInterval11az[16]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->minInterval11az:S

    .line 180
    invoke-static {v1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", maxPreamble[8]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxPreamble:Lcom/android/server/ranging/oob/packets/PreambleType;

    .line 183
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", maxChannelWidth[8]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->maxChannelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 186
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", channels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->channels:Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    .line 189
    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 192
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->fieldWidth()I

    move-result v1

    .line 151
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/Capabilities;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 1

    .line 0
    const/16 p0, 0x12

    return p0
.end method
