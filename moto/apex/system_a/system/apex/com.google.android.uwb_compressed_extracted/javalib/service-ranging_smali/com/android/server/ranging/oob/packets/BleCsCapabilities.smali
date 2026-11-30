.class public final Lcom/android/server/ranging/oob/packets/BleCsCapabilities;
.super Lcom/android/server/ranging/oob/packets/Capabilities;
.source "BleCsCapabilities.java"


# instance fields
.field protected final address:[B

.field protected final securityLevels:B


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;)V
    .registers 3

    .line 17
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Capabilities;-><init>(Lcom/android/server/ranging/oob/packets/Capabilities$Builder;)V

    .line 18
    iget-byte v0, p1, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;->securityLevels:B

    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->securityLevels:B

    .line 19
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;->address:[B

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->address:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;Lcom/android/server/ranging/oob/packets/BleCsCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;-><init>(Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/4 p0, 0x7

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;
    .registers 6

    .line 36
    new-instance v0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;-><init>()V

    .line 37
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 38
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;->setSecurityLevels(B)Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;

    const/4 v1, 0x6

    .line 40
    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_10
    if-ge v3, v1, :cond_1b

    .line 42
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 44
    :cond_1b
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/BleCsCapabilities$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 93
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;

    const/4 v2, 0x0

    if-eqz v1, :cond_22

    check-cast p1, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;

    .line 94
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/Capabilities;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->securityLevels:B

    iget-byte v3, p1, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->securityLevels:B

    if-ne v1, v3, :cond_22

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->address:[B

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->address:[B

    .line 96
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_22

    return v0

    :cond_22
    return v2
.end method

.method public getAddress()[B
    .registers 1

    .line 72
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->address:[B

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 101
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 102
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->securityLevels:B

    invoke-static {v1}, Ljava/lang/Byte;->hashCode(B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 103
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->address:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 5

    .line 50
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 51
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->securityLevels:B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 52
    :goto_14
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->address:[B

    array-length v3, v2

    if-ge v1, v3, :cond_21

    .line 53
    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 55
    :cond_21
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/Capabilities;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ securityLevels[8]=0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->securityLevels:B

    .line 81
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", address="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->address:[B

    .line 84
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 87
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->fieldWidth()I

    move-result v1

    .line 77
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/Capabilities;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 1

    .line 0
    const/16 p0, 0x9

    return p0
.end method
