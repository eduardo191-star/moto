.class public final Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;
.super Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;
.source "WifiPdUnauthenticatedConfiguration.java"


# instance fields
.field protected final empty:[B


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;)V
    .registers 2

    .line 16
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;)V

    .line 17
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->empty:[B

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->empty:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->empty:[B

    array-length p0, p0

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
    .registers 6

    .line 35
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;-><init>()V

    .line 36
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    .line 37
    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v1, :cond_17

    .line 39
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 41
    :cond_17
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;->setEmpty([B)Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 75
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    check-cast p1, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;

    .line 76
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->empty:[B

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->empty:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_1c

    return v0

    :cond_1c
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 81
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 82
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->empty:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 5

    .line 47
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    .line 48
    :goto_f
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->empty:[B

    array-length v3, v2

    if-ge v1, v3, :cond_1c

    .line 49
    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 51
    :cond_1c
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ empty="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->empty:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->fieldWidth()I

    move-result v1

    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 2

    .line 56
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/WifiPdConfiguration;->width()I

    move-result v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiPdUnauthenticatedConfiguration;->fieldWidth()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
