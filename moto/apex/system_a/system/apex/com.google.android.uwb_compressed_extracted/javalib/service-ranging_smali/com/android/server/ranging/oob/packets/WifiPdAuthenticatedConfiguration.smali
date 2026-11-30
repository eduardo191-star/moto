.class public final Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;
.super Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;
.source "WifiPdAuthenticatedConfiguration.java"


# instance fields
.field protected final deviceIk:[B

.field protected final password:[B


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;)V
    .registers 3

    .line 17
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;)V

    .line 18
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->deviceIk:[B

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->deviceIk:[B

    .line 19
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->password:[B

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->password:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 74
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->password:[B

    array-length p0, p0

    add-int/lit8 p0, p0, 0x11

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 7

    .line 37
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;-><init>()V

    const/16 v1, 0x10

    .line 39
    new-array v2, v1, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_b
    if-ge v4, v1, :cond_16

    .line 41
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    aput-byte v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 43
    :cond_16
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->setDeviceIk([B)Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    .line 44
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 47
    new-array v2, v1, [B

    :goto_1f
    if-ge v3, v1, :cond_2a

    .line 49
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    .line 51
    :cond_2a
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;->setPassword([B)Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 106
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;

    const/4 v2, 0x0

    if-eqz v1, :cond_26

    check-cast p1, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;

    .line 107
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->deviceIk:[B

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->deviceIk:[B

    .line 108
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->password:[B

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->password:[B

    .line 109
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_26

    return v0

    :cond_26
    return v2
.end method

.method public getDeviceIk()[B
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->deviceIk:[B

    return-object p0
.end method

.method public getPassword()[B
    .registers 1

    .line 82
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->password:[B

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 114
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 115
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->deviceIk:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 116
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->password:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 6

    .line 57
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 58
    :goto_10
    iget-object v3, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->deviceIk:[B

    array-length v4, v3

    if-ge v2, v4, :cond_1d

    .line 59
    aget-byte v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 61
    :cond_1d
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->password:[B

    array-length v2, v2

    int-to-byte v2, v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 62
    :goto_24
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->password:[B

    array-length v3, v2

    if-ge v1, v3, :cond_31

    .line 63
    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 65
    :cond_31
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ deviceIk="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->deviceIk:[B

    .line 90
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", passwordSize[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->password:[B

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x8

    .line 94
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", password="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->password:[B

    .line 97
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 100
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->fieldWidth()I

    move-result v1

    .line 87
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 2

    .line 70
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->width()I

    move-result v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdAuthenticatedConfiguration;->fieldWidth()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
