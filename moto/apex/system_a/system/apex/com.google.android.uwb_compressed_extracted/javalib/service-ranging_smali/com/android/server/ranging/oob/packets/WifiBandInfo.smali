.class public final Lcom/android/server/ranging/oob/packets/WifiBandInfo;
.super Ljava/lang/Object;
.source "WifiBandInfo.java"


# instance fields
.field protected final band:Lcom/android/server/ranging/oob/packets/WifiBand;

.field protected final bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

.field protected final numRxChains:B


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;)V
    .registers 3

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->band:Lcom/android/server/ranging/oob/packets/WifiBand;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->band:Lcom/android/server/ranging/oob/packets/WifiBand;

    .line 18
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 19
    iget-byte p1, p1, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->numRxChains:B

    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->numRxChains:B

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;Lcom/android/server/ranging/oob/packets/WifiBandInfo-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiBandInfo;-><init>(Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method protected static fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/WifiBandInfo;
    .registers 3

    .line 27
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;-><init>()V

    .line 28
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 29
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/WifiBand;->fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBand;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->setBand(Lcom/android/server/ranging/oob/packets/WifiBand;)Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;

    .line 30
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 31
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->setBandwidth(Lcom/android/server/ranging/oob/packets/WifiBandwidth;)Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;

    .line 32
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    .line 33
    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->setNumRxChains(B)Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;

    .line 34
    invoke-virtual {v0}, Lcom/android/server/ranging/oob/packets/WifiBandInfo$Builder;->build()Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 84
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    const/4 v2, 0x0

    if-eqz v1, :cond_26

    check-cast p1, Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    .line 85
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->band:Lcom/android/server/ranging/oob/packets/WifiBand;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->band:Lcom/android/server/ranging/oob/packets/WifiBand;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 86
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->numRxChains:B

    iget-byte p1, p1, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->numRxChains:B

    if-ne p0, p1, :cond_26

    return v0

    :cond_26
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 92
    iget-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->band:Lcom/android/server/ranging/oob/packets/WifiBand;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 93
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 94
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->numRxChains:B

    invoke-static {p0}, Ljava/lang/Byte;->hashCode(B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 3

    .line 38
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 39
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->band:Lcom/android/server/ranging/oob/packets/WifiBand;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/WifiBand;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 40
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 41
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->numRxChains:B

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 42
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiBandInfo{ band[8]="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->band:Lcom/android/server/ranging/oob/packets/WifiBand;

    .line 69
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", bandwidth[8]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->bandwidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

    .line 72
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", numRxChains[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->numRxChains:B

    .line 76
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
