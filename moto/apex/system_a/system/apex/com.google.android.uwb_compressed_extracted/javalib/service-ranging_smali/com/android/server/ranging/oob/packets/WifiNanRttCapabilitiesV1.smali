.class public final Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;
.super Lcom/android/server/ranging/oob/packets/Capabilities;
.source "WifiNanRttCapabilitiesV1.java"


# instance fields
.field protected final bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

.field protected final features:B

.field protected final numRxChains:B

.field protected final periodic:Z


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;)V
    .registers 3

    .line 18
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Capabilities;-><init>(Lcom/android/server/ranging/oob/packets/Capabilities$Builder;)V

    .line 19
    iget-byte v0, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->features:B

    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->features:B

    .line 20
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->periodic:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->periodic:Z

    .line 21
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 22
    iget-byte p1, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->numRxChains:B

    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->numRxChains:B

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;-><init>(Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;
    .registers 4

    .line 40
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;-><init>()V

    .line 41
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 42
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->setFeatures(B)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    .line 43
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 44
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    int-to-byte v1, v1

    if-eqz v1, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->setPeriodic(Z)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    .line 45
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 46
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->setBandwidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    .line 47
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    .line 48
    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;->setNumRxChains(B)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 115
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;

    const/4 v2, 0x0

    if-eqz v1, :cond_2e

    check-cast p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;

    .line 116
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/Capabilities;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->features:B

    iget-byte v3, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->features:B

    if-ne v1, v3, :cond_2e

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->periodic:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->periodic:Z

    if-ne v1, v3, :cond_2e

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 119
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->numRxChains:B

    iget-byte p1, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->numRxChains:B

    if-ne p0, p1, :cond_2e

    return v0

    :cond_2e
    return v2
.end method

.method public getPeriodic()Z
    .registers 1

    .line 76
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->periodic:Z

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 125
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 126
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->features:B

    invoke-static {v1}, Ljava/lang/Byte;->hashCode(B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 127
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->periodic:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 128
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 129
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->numRxChains:B

    invoke-static {p0}, Ljava/lang/Byte;->hashCode(B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 3

    .line 54
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 55
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->features:B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 56
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->periodic:Z

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 57
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 58
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->numRxChains:B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 59
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/Capabilities;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ features[8]=0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->features:B

    .line 93
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", periodic[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->periodic:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reserved[7]=..., bandwidth[8]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 102
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", numRxChains[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->numRxChains:B

    .line 106
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 109
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->fieldWidth()I

    move-result v1

    .line 89
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/Capabilities;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 1

    .line 0
    const/4 p0, 0x6

    return p0
.end method
